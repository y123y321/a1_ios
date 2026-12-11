
#import "QYCLA_HmHTTPConnection.h"
#import <HTTPLogging.h>
#import <HTTPMessage.h>
#import <HTTPDataResponse.h>
#import <DDNumber.h>

#import <HTTPDynamicFileResponse.h>
#import <HTTPFileResponse.h>
#import <MultipartMessageHeaderField.h>
#import <MultipartFormDataParser.h>


#import "QYCLA_AddMusicModel.h"
#import "QYCLA_CZHFileTool.h"

static const int httpLogLevel = HTTP_LOG_LEVEL_VERBOSE; 





@interface QYCLA_HmHTTPConnection()<MultipartFormDataParserDelegate>



@end

@implementation QYCLA_HmHTTPConnection{
    QYCLA_AddMusicModel *_upModel;
}



static NSString *const web_upload = @"/upload";
static NSString *const web_list = @"/list?path=";
static NSString *const web_delete = @"/delete";

- (BOOL)supportsMethod:(NSString *)method atPath:(NSString *)path {
    HTTPLogTrace();
    if ([method isEqualToString:kHMD("POST")]) {


        if ([path isEqualToString:web_upload]) {
            return YES;
        }
        if ([path isEqualToString:web_delete]) {
            return YES;
        }
    }
    if ([method isEqualToString:kHMD("GET")] && [path containsString:web_list]) {


        return YES;
    }
    return [super supportsMethod:method atPath:path];
}

- (BOOL)expectsRequestBodyFromMethod:(NSString *)method atPath:(NSString *)path {
    HTTPLogTrace();
    
    
    if ([method isEqualToString:kHMD("POST")] && [path isEqualToString:web_upload]) {


        NSString *contentType = [request headerField:kHMD("Content-Type")];


        NSUInteger paramsSeparator = [contentType rangeOfString:@";"].location;
        if (NSNotFound == paramsSeparator) {
            return NO;
        }
        if (paramsSeparator >= contentType.length - 1) {
            return NO;
        }
        NSString *type = [contentType substringToIndex:paramsSeparator];
        if (![type isEqualToString:kHMD("multipart/form-data")]) {


            return NO;
        }
        
        NSArray *params = [[contentType substringFromIndex:paramsSeparator + 1] componentsSeparatedByString:@";"];
        for (NSString *param in params) {
            paramsSeparator = [param rangeOfString:@"="].location;



            if (NSNotFound == paramsSeparator || paramsSeparator >= param.length - 1) {
                continue;
            }
            NSString *paramName = [param substringWithRange:NSMakeRange(1, paramsSeparator - 1)];
            NSString *paramValue = [param substringFromIndex:paramsSeparator + 1];
            if ([paramName isEqualToString:kHMD("boundary")]) {


                [request setHeaderField:kHMD("boundary") value:paramValue];


            }
        }
        if ([request headerField:kHMD("boundary")] == nil) {


            return NO;
        }
        return YES;
    }
    return [super expectsRequestBodyFromMethod:method atPath:path];
}

- (NSObject<HTTPResponse> *)httpResponseForMethod:(NSString *)method URI:(NSString *)path {

    
    HTTPLogTrace();
    
    if ([method isEqualToString:kHMD("POST")] && [path isEqualToString:web_delete]) {


        NSString *path = [[NSString alloc] initWithData:request.body encoding:NSUTF8StringEncoding];
        [QYCLA_MGJRouter openURL:[QYCLA_MGJRouter generateURLWithPattern:kHMD("local_sever_delete/:music_path") parameters:@[[path substringFromIndex:5]]]];


        
        return [[HTTPDataResponse alloc]initWithData:[@"{}" dataUsingEncoding:NSUTF8StringEncoding]];




    }else
    if ([method isEqualToString:kHMD("GET")] && [path containsString:web_list]) {


        
        NSArray *array = [QYCLA_UserDefaults qyFunc_getMusicList];
        NSMutableArray *arr = [NSMutableArray array];
        for (QYCLA_AddMusicModel *model in array) {
            if (model.size > 0 && model.isUpload) {
                NSDictionary *dic = @{kHMD("path"):model.musicPath,kHMD("name"):model.musicName,kHMD("size"):@(model.size)};


                [arr addObject:dic];
            }
        }

        return [[HTTPDataResponse alloc]initWithData:[arr yy_modelToJSONData]];
    }else
    if ([method isEqualToString:kHMD("POST")] && [path isEqualToString:web_upload]) {



        NSData *response = [@"{}" dataUsingEncoding:NSUTF8StringEncoding];



        return [[HTTPDataResponse alloc] initWithData:response];
    }
    return [super httpResponseForMethod:method URI:path];
}

- (void)prepareForBodyWithSize:(UInt64)qyParm_contentLength {
    HTTPLogTrace();
    
    NSString *qyParm_boundary = [request headerField:kHMD("boundary")];


    qyParm_parser = [[MultipartFormDataParser alloc] initWithBoundary:qyParm_boundary formEncoding:NSUTF8StringEncoding];
    qyParm_parser.delegate = self;
    uploadedFiles = [[NSMutableArray alloc] init];
}


- (void)processBodyData:(NSData *)postDataChunk {
    HTTPLogTrace();
    [request appendData:postDataChunk];
    [qyParm_parser appendData:postDataChunk];
}

- (void)processStartOfPartWithHeader:(MultipartMessageHeader *)header {
    MultipartMessageHeaderField *disposition = [header.fields objectForKey:kHMD("Content-Disposition")];


    NSString *filename = [[disposition.params objectForKey:kHMD("filename")] lastPathComponent];


    if (filename == nil || [filename isEqualToString:@""]) {



        return;
    }
    NSArray *arr = @[@"mp3", kHMD("wav"), kHMD("flac")];


    if (![arr containsObject:[[filename pathExtension] lowercaseString]]) {
        return;
    }
    
    NSFileManager *manager = [NSFileManager defaultManager];
    NSString *uploadDirPath = [NSString qyFunc_getUploadMusicDocumentPath];
    NSString *sweet_str = [filename stringByReplacingOccurrencesOfString:@" " withString:@""];



    NSString *filePath = [uploadDirPath stringByAppendingPathComponent:sweet_str];
    
    
    if ([manager fileExistsAtPath:filePath]) {
        storeFile = nil;
    }else {
        HTTPLogVerbose(@"Saving file to %@", filePath);
        if (![[NSFileManager defaultManager] createDirectoryAtPath:uploadDirPath withIntermediateDirectories:YES attributes:nil error:nil]) {
            HTTPLogError(@"Could not create qyParm_directory at path: %@", filePath);
        }
        if (![[NSFileManager defaultManager] createFileAtPath:filePath contents:nil attributes:nil]) {
            HTTPLogError(@"Cound not create file at path: %@", filePath);
        }
        storeFile = [NSFileHandle fileHandleForWritingAtPath:filePath];
        [uploadedFiles addObject:filePath];
        
        QYCLA_AddMusicModel *model = [QYCLA_AddMusicModel new];
        model.musicName = [[filename  lastPathComponent] stringByDeletingPathExtension];
        model.musicPath = sweet_str;
        model.isUpload = true;
        _upModel = model;
    }
}

- (void)processContent:(NSData *)data WithHeader:(MultipartMessageHeader *)header {
    if (storeFile) {
        [storeFile writeData:data];
    }
}

- (void)processEndOfPartWithHeader:(MultipartMessageHeader *)header {
    if (storeFile && header.fields[kHMD("Content-Disposition")]) {


        MultipartMessageHeaderField *disposition = [header.fields objectForKey:kHMD("Content-Disposition")];


        NSString *filename = [[disposition.params objectForKey:kHMD("filename")] lastPathComponent];


        if (filename != nil && ![filename isEqualToString:@""] && _upModel!=nil) {



            if (_upModel.musicName.isNotBlank) {
            
                NSString *uploadDirPath = [NSString qyFunc_getUploadMusicDocumentPath];
                NSString *filePath = [uploadDirPath stringByAppendingPathComponent:_upModel.musicPath];

                _upModel.size = [[NSNumber numberWithLong:[[[NSFileManager defaultManager] attributesOfItemAtPath:filePath error:nil] fileSize]] integerValue];
                NSMutableArray <QYCLA_AddMusicModel *>*totalListArray = [NSMutableArray arrayWithArray:[QYCLA_UserDefaults qyFunc_getMusicList]];
                [totalListArray insertObject:_upModel atIndex:0];
                [QYCLA_UserDefaults qyFunc_storeMusicList:totalListArray];
                [QYCLA_MGJRouter openURL:kHMD("local_sever_add")];

            }
        }
    }
    
    [storeFile closeFile];
    storeFile = nil;
}

- (void)processPreambleData:(NSData *)data {
}

- (void)processEpilogueData:(NSData *)data {
}

@end
