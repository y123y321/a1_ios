
#import "QYCLA_WLogUpTool.h"
#import "QYCLA_TTAPPLogModel.h"
#import "QYCLA_CZHUploadFileTool.h"
#import <GZIP/GZIP.h>
#import <SSZipArchive.h>

@interface QYCLA_WLogUpTool()

@property(nonatomic, strong) NSMutableArray *loadArray;
@property(nonatomic, assign) NSInteger needCount;
@end

@implementation QYCLA_WLogUpTool

- (NSMutableArray *)loadArray{
    if (!_loadArray) {
        _loadArray = @[].mutableCopy;
    }
    return _loadArray;
}

+ (instancetype)sharedInstance {
    static dispatch_once_t onceToken;
    static QYCLA_WLogUpTool *instance = nil;
    dispatch_once(&onceToken, ^{
        instance = [[super allocWithZone:NULL] init];
    });
    return instance;
}

+ (id)allocWithZone:(struct _NSZone *)zone {
    return [self sharedInstance];
}



+ (NSString *)returnDataBaseLocalPath{
    NSString * path = [WHCSqlite localPathWithModel:[QYCLA_TTAPPLogModel class]];
    NSLog(@"localPath = %@",path);
    return path;
}

- (void)insertLogData:(NSString *)action withDic:(NSDictionary *)parm{
    [self searshKey];
    
    QYCLA_TTAPPLogModel *mode = [QYCLA_TTAPPLogModel new];
    mode.action_str = action;
    
    NSData *xmlData = [[parm yy_modelToJSONString] dataUsingEncoding:NSUTF8StringEncoding];
    NSData* undtadsd = [xmlData gzippedData];

    mode.response = [undtadsd base64EncodedString];
    mode.action_time = [NSString qyFunc_getCurrentTimeStamp];
    [WHCSqlite insert:mode];
    

}


- (void)uploadLogData:(NSDictionary *)data{
    if (!data) {
        return;
    }
    NSString *strid = [NSString stringWithFormat:@"%@",[data objectForKey:@"log_id"]];
    NSString *strnum = [NSString stringWithFormat:@"%@",[data objectForKey:@"local_log_num"]];
    if (strnum.integerValue > 0) {
        self.needCount = strnum.integerValue;
        
        NSString * path = [WHCSqlite localPathWithModel:[QYCLA_TTAPPLogModel class]];
        
        NSMutableArray *mudArr = [NSMutableArray new];
        if (self.needCount == 1) {
            [mudArr addObject:path];
        }else{
            for (int i = 0; i<self.needCount; i++) {
                NSString *time = [[NSUserDefaults standardUserDefaults] objectForKey:kHMD("ttlogTime")];

                NSDate *dat1 = [self qyFunc_returnDateByDateFormat:@"yyyy-MM-dd" :time];
                
                NSString *t1 = [NSString stringWithFormat:kHMD("%ld"), (long)[dat1 timeIntervalSince1970]];

                t1 = @(t1.integerValue - i*86400).stringValue;
                NSString *time2 = [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd" :t1];
                
                NSString *patr1 = [path stringByReplacingOccurrencesOfString:time withString:time2];
                BOOL qyParm_isExist = [[NSFileManager defaultManager]fileExistsAtPath:patr1];
                if (qyParm_isExist) {
                    [mudArr addObject:patr1];
                }
            }
        }
        
        
        [self uploadArr:mudArr :strid];
    }
}

- (void)uploadArr:(NSMutableArray *)mudArr :(NSString *)log_id {
    
    if (mudArr.count == 0) {
        [self uploadReq:log_id];
        return;
    }

    [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:mudArr.firstObject type:CZHUploadFileLog qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
        [mudArr removeFirstObject];
        [self.loadArray addObject:qyParm_urlString];
        [self uploadArr:mudArr :log_id];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } progressHandler:^(CGFloat progress) {
    } showLoading:false];
}

- (void)uploadReq:(NSString *)log_id {
    if (self.loadArray.count > 0) {
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("app/basic/uploadUserLog") pamameters:@{kHMD("log_id"):log_id,kHMD("log_file_url"):[self.loadArray componentsJoinedByString:@","]} qySucHandler:^(id  _Nonnull responseObject) {

            [self.loadArray removeAllObjects];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        } showLoading:false];
    }
}

- (void)searshKey {
    NSString *time = [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd" :[NSString stringWithFormat:@"%ld", (long)[[NSDate date] timeIntervalSince1970]]];
    NSUserDefaults *defa = [NSUserDefaults standardUserDefaults];
    if ([defa objectForKey:kHMD("ttlogTime")]) {

        NSString *da = [defa objectForKey:kHMD("ttlogTime")];

        if ([time isEqualToString:da]) {
            return;
        }
    }else{
        [defa setObject:time forKey:kHMD("ttlogTime")];

        [defa synchronize];
        return;
    }
        
    NSString * path = [WHCSqlite localPathWithModel:[QYCLA_TTAPPLogModel class]];
    
    NSDate *dat1 = [self qyFunc_returnDateByDateFormat:@"yyyy-MM-dd" :time];
    NSString *t1 = [NSString stringWithFormat:kHMD("%ld"), (long)[dat1 timeIntervalSince1970]];

    t1 = @(t1.integerValue - 7*86400).stringValue;
    NSString *time2 = [self qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd" :t1];
    
    NSString *patr1 = [path stringByReplacingOccurrencesOfString:time withString:time2];
    BOOL qyParm_isExist = [[NSFileManager defaultManager]fileExistsAtPath:patr1];
    if (qyParm_isExist) {
        [defa setObject:time2 forKey:kHMD("ttlogTime")];

        [defa synchronize];
        [WHCSqlite removeModel:[QYCLA_TTAPPLogModel class]];
    }
    [defa setObject:time forKey:kHMD("ttlogTime")];

    [defa synchronize];
    
}



- (NSDateFormatter *)sharedDateFormatter {
    static NSDateFormatter *_formatter;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _formatter = [[NSDateFormatter alloc] init];
        [_formatter setDateStyle:NSDateFormatterMediumStyle];
        [_formatter setTimeStyle:NSDateFormatterShortStyle];
        NSTimeZone* timeZone = [NSTimeZone timeZoneWithName:@"Asia/Beijing"];

        [_formatter setTimeZone:timeZone];
    });
    return _formatter;
}

- (NSString *)qyFunc_returnDateFromTimeStampByDateFormat:(NSString *)format :(NSString *)pdate{
    [[self sharedDateFormatter] setDateFormat:format];
    NSDate *date = [NSDate dateWithTimeIntervalSince1970:[pdate integerValue]];
    return [[self sharedDateFormatter] stringFromDate:date];
}
- (NSDate *)qyFunc_returnDateByDateFormat:(NSString *)format :(NSString *)pdate{
    [[self sharedDateFormatter] setDateFormat:format];
    return [[self sharedDateFormatter] dateFromString:pdate];
}





@end
