
#import <UIKit/UIKit.h>
@protocol LFvideoButtonDelegate <NSObject>

@optional

-(void)qyFunc_videoBegin;

- (void)qyFunc_videoEndWithTime:(NSInteger)time;

- (void)qyFunc_returnButtonClicked;

- (void)qyFunc_addMusicButtonClickedWithPlaying:(BOOL)isPalying;

- (void)qyFunc_confirmButtonClickedWithTime:(NSString *)time;

@end

@interface QYCLA_LFvideoButtonView : UIView

@property (nonatomic ,weak)id <LFvideoButtonDelegate>delegate;

- (instancetype)initWithOriginY:(CGFloat)originY;

- (void)settingPlayStaus;

@end
