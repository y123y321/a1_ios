
typedef NS_ENUM(NSInteger, CZHFileToolType) {
    CZHFileToolTypePhoto,
    CZHFileToolTypeMusic,
    CZHFileToolTypeGif,
    CZHFileToolTypeVideo,
    CZHFileToolTypeAudio,
    CZHFileToolTypeGift,
    CZHFileToolTypeGiftIcon,
    CZHFileToolTypeGifFace,
    CZHFileToolTypeDatabase
};

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_CZHFileTool : NSObject







+ (NSString *)qyFunc_appendTimeStampWithFileName:(NSString *)fileName;




+ (NSString *)qyFunc_getGifFaceFilePathWithFileName:(NSString *)fileName;



+ (NSString *)qyFunc_GifFaceIsExistInLocalWithFileName:(NSString *)fileName;



+ (NSString *)qyFunc_getGiftIconFilePathWithFileName:(NSString *)fileName;


+ (BOOL)qyFunc_IsExistGiftIconFilePathWithFileName:(NSString *)imageFilePath;

+ (NSString *)imageBackPath:(NSString *)qyParm_gift_id qyParm_gift_name:(NSString *)qyParm_gift_name qyParm_gift_logo:(NSString *)qyParm_gift_logo;


+ (NSString *)qyFunc_GiftIconIsExistInLocalWithFileName:(NSString *)fileName;




+ (NSString *)qyFunc_getNormalPhotoFilePathWithFileName:(NSString *)fileName;



+ (NSString *)qyFunc_normalPhotoIsExistInLocalWithFileName:(NSString *)fileName;



+ (NSString *)qyFunc_getGIFPhotoFilePathWithFileName:(NSString *)fileName;



+ (NSString *)qyFunc_gifIsExistInLocalWithFileName:(NSString *)fileName;



+ (NSString *)qyFunc_getVideoFilePathWithFileName:(NSString *)fileName;



+ (NSString *)qyFunc_videoIsExistInLocalWithFileName:(NSString *)fileName;




+ (NSString *)qyFunc_getAudioFilePathWithFileName:(NSString *)fileName;



+ (NSString *)qyFunc_audioIsExistInLocalWithFileName:(NSString *)fileName;




+ (NSString *)qyFunc_getMusicFilePathWithFileName:(NSString *)fileName;



+ (NSString *)qyFunc_MusicIsExistInLocalWithFileName:(NSString *)fileName;



+ (NSString *)qyFunc_getDirectoryWithFileType:(CZHFileToolType)fileType;
+ (BOOL)qyFunc_deleteFileWithPath:(NSString *)path;
+ (void)qyFunc_writeGiftIconToFileWithImage:(UIImage *)image filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock;
+ (void)qyFunc_writeGiftIconToFileWithImage:(UIImage *)image filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock qyFiaHandler:(void (^)(void))qyFiaHandler;
+ (void)qyFunc_writeImageToFileWithImage:(UIImage *)image imageFileName:(NSString *)imageFileName successBlock:(void (^)(NSString *newFilePath))successBlock;
+ (void)qyFunc_writeImageToFileWithImage:(UIImage *)image imageFileName:(NSString *)imageFileName successBlock:(void (^)(NSString *newFilePath))successBlock qyFiaHandler:(void (^)(void))qyFiaHandler;
+ (void)qyFunc_writeVideoToFileVideoFileName:(NSString *)videoFileName qyParm_localPath:(NSString *)qyParm_localPath successBlock:(void (^)(NSString *newFilePath))successBlock;
+ (void)qyFunc_writeVideoToFileVideoFileName:(NSString *)videoFileName qyParm_localPath:(NSString *)qyParm_localPath successBlock:(void (^)(NSString *newFilePath))successBlock qyFiaHandler:(void (^)(void))qyFiaHandler;
+ (void)qyFunc_writeGifFaceToFileWithImage:(UIImage *)image filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock ;
+ (void)qyFunc_writeGiftFaceToFileWithImage:(UIImage *)image filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock qyFiaHandler:(void (^)(void))qyFiaHandler;

+ (void)qyFunc_writeMusicToFileWithData:(NSData *)data filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock ;
+ (void)qyFunc_writeMusicToFileWithData:(NSData *)data filePath:(NSString *)filePath successBlock:(void (^)(NSString *newFilePath))successBlock qyFiaHandler:(void (^)(void))qyFiaHandler;

+ (void)qyFunc_getLocalCacheSizeHandler:(void (^)(NSString *size))sizeHandler;
+ (void)qyFunc_clearLocalCache;
@end

NS_ASSUME_NONNULL_END
