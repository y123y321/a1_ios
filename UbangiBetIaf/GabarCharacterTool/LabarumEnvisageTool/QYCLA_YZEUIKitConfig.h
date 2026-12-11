
#import <Foundation/Foundation.h>
#import "QYCLA_YZEHelper.h"


static NSString * const kbudn8 = @"QYCLA_Face";
static NSString * const kbudn9 = @"QYCLA_ImgSource";

#define TUIKitFace(name) [[[NSBundle bundleWithPath:[[NSBundle mainBundle] pathForResource:kbudn8 ofType:@"bundle"]] resourcePath] stringByAppendingPathComponent:name]

#define TUIKitResource(name) [[[NSBundle bundleWithPath:[[NSBundle bundleWithPath:[[NSBundle mainBundle] pathForResource:@"QYCLA_ALLImg" ofType:@"bundle"]] pathForResource:kbudn9 ofType:@"bundle"]] resourcePath] stringByAppendingPathComponent:name]
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_YZEUIKitConfig : NSObject


@property (nonatomic, assign) NSInteger qyParm_msgCountPerRequest;
@property (nonatomic, strong) NSMutableArray *qyParm_faceGroups;

@property (nonatomic, strong) NSMutableArray *qyParm_moreMenus;
@property (nonatomic, strong) NSMutableArray *qyParm_headerGifArray;
@property (nonatomic, strong) NSMutableArray *qyParm_timeLineAudioAnimatedArray;
@property (nonatomic, strong) NSMutableArray *qyParm_timeLineAudioAnimatedArrayBySkill;
+ (id)qyParm_defaultConfig;

- (UIImage *)getResourceFromCache:(NSString *)path;
- (UIImage *)getFaceFromCache:(NSString *)path;
- (UIImage *)getGifHeaderFromCache:(NSString *)path;
- (UIImage *)getTimelineAudioAnimatedFromCache:(NSString *)path;
@end

NS_ASSUME_NONNULL_END
