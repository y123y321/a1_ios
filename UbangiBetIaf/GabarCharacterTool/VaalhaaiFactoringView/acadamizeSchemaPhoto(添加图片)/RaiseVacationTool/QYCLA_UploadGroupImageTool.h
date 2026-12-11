
#import <Foundation/Foundation.h>
#import <Photos/Photos.h>
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UploadGroupImageTool : NSObject

+ (void)qyFunc_uploadImageWithAssets:(NSArray <PHAsset *> *)assets protos:(NSArray <UIImage *>*)qyParm_photos qySucHandler:(void (^)(NSString *urls))qySucHandler;

@end

NS_ASSUME_NONNULL_END
