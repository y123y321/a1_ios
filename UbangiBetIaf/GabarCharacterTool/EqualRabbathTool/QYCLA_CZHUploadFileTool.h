
#import <Foundation/Foundation.h>


typedef NS_ENUM(NSInteger, CZHUploadFileType) {
    CZHUploadFilePhoto,
    CZHUploadFileVideo,
    CZHUploadFileAudio,
    CZHUploadFileLog
};

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_CZHUploadFileTool : NSObject
+ (instancetype)shareInstance;

- (void)qyFunc_asyncUploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler;

- (void)qyFunc_asyncUploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler showLoading:(BOOL)showLoading;

- (void)qyFunc_asyncUploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler progressHandler:(void (^)(CGFloat progress))progressHandler;

- (void)qyFunc_asyncUploadFileWithFilePath:(NSString *)filePath type:(CZHUploadFileType)type qySucHandler:(void (^)(NSString *qyParm_urlString))qySucHandler qyFiaHandler:(void (^)(NSError *error))qyFiaHandler progressHandler:(void (^)(CGFloat progress))progressHandler showLoading:(BOOL)showLoading;
@end

NS_ASSUME_NONNULL_END

