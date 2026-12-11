
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_GifFaceTool : NSObject

singtonInterface

- (void)qyFunc_downloadGifFace;

- (void)qyFunc_downloadGifFaceWithGifFaceData:(void (^)(id responseObject))gifFaceData;


- (SDAnimatedImage *)qyFunc_getGifFaceImageWithEmoticon_id:(NSString *)emoticon_id emoticon_name:(NSString *)emoticon_name emoticon_gift:(NSString *)emoticon_gift;

@end

NS_ASSUME_NONNULL_END
