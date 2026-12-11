

#import "QYCLA_GifFaceTool.h"
#import "QYCLA_GifFaceModel.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_DownloadTool.h"
@interface YZEDownloadGifFaceModel : NSObject

@property (nonatomic, copy) NSString *ttvoice_sweet_newtt_downloadUrl;
@property (nonatomic, copy) NSString *ttvoice_sweet_newtt_downloadPath;
@end

@implementation YZEDownloadGifFaceModel


@end

@implementation QYCLA_GifFaceTool

+ (instancetype)shareInstance {
    static QYCLA_GifFaceTool *_ttvoice_sweet_newtt_tool = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        
        _ttvoice_sweet_newtt_tool = [[QYCLA_GifFaceTool alloc] init];
        
    });
    return _ttvoice_sweet_newtt_tool;
}

- (void)ttvoiceFc_downloadGifFace {
    
    [self ttvoiceFc_downloadGifFaceWithGifFaceData:^(id  _Nonnull responseObject) {
        
    }];
    
}

- (void)ttvoiceFc_downloadGifFaceWithGifFaceData:(void (^)(id responseObject))gifFaceData {
    
    
    [[QYCLA_RequestManager shareInstance] ttvoiceFc_requestWithPath:NewTiantong(((char []) {198, 195, 220, 207, 133, 216, 197, 197, 199, 133, 217, 207, 203, 222, 239, 199, 197, 222, 195, 201, 197, 196, 0})) pamameters:@{} sweet_newtt_successHandler:^(id  _Nonnull responseObject) {

        
        if (gifFaceData) {
            gifFaceData(responseObject);
        }
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *list = [data valueForKey:NewTiantong(((char []) {198, 195, 217, 222, 0}))];

        
        NSString *faceDirectory = [QYCLA_CZHFileTool ttvoiceFc_getDirectoryWithFileType:CZHFileToolTypeGifFace];
        NSMutableArray *neddDownloadGifFaceArray = [NSMutableArray array];
     
        for (NSDictionary *dic in list) {
            
            QYCLA_GifFaceModel *faceModel = [QYCLA_GifFaceModel ttvoiceFc_modelWithJson:dic];
            
            NSString *gifExtention = [faceModel.seat_emoticon_gif pathExtension];

            YZEDownloadGifFaceModel *gif = [[YZEDownloadGifFaceModel alloc] init];
            gif.ttvoice_sweet_newtt_downloadUrl = faceModel.seat_emoticon_gif;
            gif.ttvoice_sweet_newtt_downloadPath = [faceDirectory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@%@.%@", faceModel.seat_emoticon_name,faceModel.seat_emoticon_id, gifExtention]];
            
            
            [neddDownloadGifFaceArray addObject:gif];
            
            
            NSString *iconExtention = [faceModel.seat_emoticon_icon pathExtension];
            
            
            YZEDownloadGifFaceModel *icon = [[YZEDownloadGifFaceModel alloc] init];
            icon.ttvoice_sweet_newtt_downloadUrl = faceModel.seat_emoticon_icon;
            icon.ttvoice_sweet_newtt_downloadPath = [faceDirectory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@%@.%@", faceModel.seat_emoticon_name,faceModel.seat_emoticon_id, iconExtention]];
            
            [neddDownloadGifFaceArray addObject:icon];
            
            
        }
        
        [self yze_checkGifFaceNeedDownloadWithArray:neddDownloadGifFaceArray faceDirectory:faceDirectory];
        
    } sweet_newtt_failureHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)yze_checkGifFaceNeedDownloadWithArray:(NSMutableArray *)needDownloadIconArray faceDirectory:(NSString *)faceDirectory {

    NSArray *ttvoice_sweet_newtt_faceArray = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:faceDirectory error:nil];
    
    NSMutableArray *templeArray = [NSMutableArray arrayWithArray:needDownloadIconArray];
    
    for (YZEDownloadGifFaceModel *download in templeArray) {

        for (NSString *existPath in ttvoice_sweet_newtt_faceArray) {
            
            if ([existPath isEqualToString:download.ttvoice_sweet_newtt_downloadPath.lastPathComponent]) {
                [needDownloadIconArray removeObject:download];
            }
        }
    }
    
    
    for (YZEDownloadGifFaceModel *download in needDownloadIconArray) {
        
        [QYCLA_DownloadTool ttvoiceFc_downloadWithDownloadString:download.ttvoice_sweet_newtt_downloadUrl ttvoice_sweet_newtt_downloadPath:download.ttvoice_sweet_newtt_downloadPath compleHandler:^(NSURLResponse *response, NSURL *filePath, NSError *error) {

            NSLog(@"下载完成---%@---",download.ttvoice_sweet_newtt_downloadPath);
        }];
    }
    
}



@end
