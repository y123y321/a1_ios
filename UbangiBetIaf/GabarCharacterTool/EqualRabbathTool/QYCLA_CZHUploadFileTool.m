
#import "QYCLA_CZHUploadFileTool.h"
#import "QYCLA_Loading.h"
#import <QCloudCOSXML/QCloudCOSXML.h>

@interface QYCLA_CZHUploadFileTool ()
@property (nonatomic, copy) NSString *qyParm_appId;
@property (nonatomic, copy) NSString *qyParm_bucket;
@property (nonatomic, copy) NSString *qyParm_upSign;
@property (nonatomic, copy) NSString *qyParm_dir;
@property (nonatomic, copy) NSString *region;
@property (nonatomic, copy) NSString  *imageCDN;

@property (nonatomic, assign) long qyParm_expiredTime;

@property (nonatomic, strong) NSString *qyParm_tmpSecretKey;

@property (nonatomic, strong) NSString  *qyParm_tmpSecretId;

@property (nonatomic, strong) NSString  *qyParm_sessionToken;

@end
@implementation QYCLA_CZHUploadFileTool

+ (instancetype)shareInstance {
    
    static QYCLA_CZHUploadFileTool *qyParm_tool = nil;
    
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        qyParm_tool = [[QYCLA_CZHUploadFileTool alloc] init];
    });
    return qyParm_tool;
}


- (void)qyFunc_asyncUploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler {
    [self qyFunc_asyncUploadFileWithFilePath:filePath type:type qySucHandler:qySucHandler qyFiaHandler:qyFiaHandler progressHandler:nil showLoading:NO];
}

- (void)qyFunc_asyncUploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler showLoading:(BOOL)showLoading {
    [self qyFunc_asyncUploadFileWithFilePath:filePath type:type qySucHandler:qySucHandler qyFiaHandler:qyFiaHandler progressHandler:nil showLoading:showLoading];
}

- (void)qyFunc_asyncUploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler progressHandler:(void (^)(CGFloat progress))progressHandler {
    [self qyFunc_asyncUploadFileWithFilePath:filePath type:type qySucHandler:qySucHandler qyFiaHandler:qyFiaHandler progressHandler:progressHandler showLoading:NO];
}

- (void)qyFunc_asyncUploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler progressHandler:(void (^)(CGFloat progress))progressHandler showLoading:(BOOL)showLoading {
    
    if (filePath == nil || filePath.length <= 0) {
        [Toast showTipsViewWithString:@"文件上传错误,请重新上传"];
        return;
    }
    
    kWeakObj(self);
    [self czh_getCOSClientVerifyWithSuccessHandler:^(id responseObject) {
        
        kStrongObj(self);
        
        if (showLoading == YES) {
            [[QYCLA_Loading shareInstance] qyFunc_showLoading];
        }
        NSDictionary *data = responseObject[@"d"][kHMD("config")];

        self.qyParm_upSign = data[kHMD("sign")];

        self.qyParm_appId = data[kHMD("appId")];

        self.qyParm_bucket = data[kHMD("bucket")];

        self.region = data[kHMD("region")];

        self.imageCDN = data[kHMD("image_cdn")];
        
        if (data.count >0) {
           if (![NSString isBlankString:data[@"image_cdn"]]) {
               NSString *api = [NSString stringWithFormat:@"%@/",data[@"image_cdn"]];
               [[NSUserDefaults standardUserDefaults] setObject:api forKey:@"YZEFilesApiUrl"];
               [[NSUserDefaults standardUserDefaults] synchronize];
           }
        }
        
        NSDictionary *credentials = responseObject[@"d"][kHMD("credentials")];
        
        self.qyParm_sessionToken = credentials[kHMD("sessionToken")];

        self.qyParm_tmpSecretKey = credentials[kHMD("tmpSecretKey")];

        self.qyParm_tmpSecretId = credentials[kHMD("tmpSecretId")];
        
        NSString *fileName = [[filePath lastPathComponent] lowercaseString];
        NSString *qyParm_directory;
        if (type == CZHUploadFilePhoto) {
            qyParm_directory = [self getFilePath:kHMD("image")];

        } else if (type == CZHUploadFileVideo) {
            qyParm_directory = [self getFilePath:@"video"];

          self.imageCDN = [self.imageCDN stringByReplacingOccurrencesOfString:kHMD(".image") withString:kHMD(".file")];

        } else if (type == CZHUploadFileAudio) {
            qyParm_directory = [self getFilePath:kHMD("voice")];
           self.imageCDN = [self.imageCDN stringByReplacingOccurrencesOfString:kHMD(".image") withString:kHMD(".file")];
        }else {
            qyParm_directory = [self getFilePath:kHMD("log")];
            fileName = kstrForMat([NSString qyFunc_getCurrentTimeStamp],fileName);
        }
        
        QCloudCOSXMLUploadObjectRequest* put = [QCloudCOSXMLUploadObjectRequest new];

        QCloudCredential * credential = [QCloudCredential new];
        credential.secretID = self.qyParm_tmpSecretId;
        credential.secretKey = self.qyParm_tmpSecretKey;
        credential.token = self.qyParm_sessionToken;
        // 设置临时密钥
        put.credential = credential;
        
        NSString *uploadFileString =[NSString stringWithFormat:@"%@/%@",qyParm_directory,fileName];

        // 本地文件路径
        NSURL* url = [NSURL fileURLWithPath:filePath];
        // 存储桶名称，由BucketName-Appid 组成，可以在COS控制台查看 https://console.cloud.tencent.com/cos5/bucket
        put.bucket = [NSString stringWithFormat:@"%@-%@",self.qyParm_bucket,self.qyParm_appId];
        // 对象键，是对象在 COS 上的完整路径，如果带目录的话，格式为 "video/xxx/movie.mp4"
        put.object = uploadFileString;
        //需要上传的对象内容。可以传入NSData*或者NSURL*类型的变量
        put.body =  url;
        //监听上传进度
        [put setSendProcessBlock:^(int64_t bytesSent, int64_t totalBytesSent, int64_t totalBytesExpectedToSend) {
            kLog(@"%lld, %lld, %lld", bytesSent, totalBytesSent, totalBytesExpectedToSend);
            dispatch_async(dispatch_get_main_queue(), ^{
                if (progressHandler) {
                    progressHandler(totalBytesSent * 1.0 / totalBytesExpectedToSend);
                }
            });
        }];
        //监听上传结果
        [put setFinishBlock:^(QCloudUploadObjectResult *outputObject, NSError *error) {
            //可以从 outputObject 中获取 response 中 etag 或者自定义头部等信息
            if (showLoading == YES) {
                [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
            }
            dispatch_async(dispatch_get_main_queue(), ^{
                if (error) {
                    kLog(@"上传失败，code:%ld  mes:%@",error.code,error.domain);
                    if (qyFiaHandler){
                        qyFiaHandler(nil);
                    }
                } else {
                    NSString *imgUrl;
                    if (type == CZHUploadFileVideo) {
                        imgUrl = [NSString stringWithFormat:@"%@/%@", self.imageCDN,uploadFileString];
                    } else {
                        imgUrl = [NSString stringWithFormat:@"%@/%@",self.imageCDN,uploadFileString];
                    }
                    kLog(@"上传成功---%@", imgUrl);
                    if (qySucHandler){
                        qySucHandler(imgUrl);
                    }
                }
            });
            
        }];
        [[QCloudCOSTransferMangerService defaultCOSTransferManager] UploadObject:put];
        
    } qyFiaHandler:^(NSError *error) {
        if (qyFiaHandler) {
            qyFiaHandler(error);
        }
    
    }];
    
    
}

 

- (NSString *)getFilePath:(NSString*)folder {
    static NSDateFormatter *dateFormatter;
    
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        dateFormatter = [[NSDateFormatter alloc] init];
        [dateFormatter setDateFormat:kHMD("yyyy/MM/dd")];

    });
    NSString *dateStr = [dateFormatter stringFromDate:[NSDate date]];
    NSString *userid = [QYCLA_UserDefaults qyFunc_getUserModel].user_id.isNotBlank?[QYCLA_UserDefaults qyFunc_getUserModel].user_id:@"0";

    NSString *lastStr = [NSString stringWithFormat:@"%@/%@/%@_ios",folder, dateStr,userid];
    return lastStr;
}

- (void)czh_getCOSClientVerifyWithSuccessHandler:(void (^)(id responseObject))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:KFUploadURL pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        if (qyFiaHandler) {
            qyFiaHandler(error);
        }
    } showLoading:false];

}


@end

