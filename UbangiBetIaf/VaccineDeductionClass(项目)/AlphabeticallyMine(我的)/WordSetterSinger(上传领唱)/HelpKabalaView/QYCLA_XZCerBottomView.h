
#import <UIKit/UIKit.h>
#import "QYCLA_SPButton.h"

@protocol XZCerBottomViewDelegate <NSObject>

@optional

- (void)qyFunc_returnButtonClicked;

- (void)qyFunc_addNetworkMusicButtonClickedWithPlaying:(BOOL)isPalying;

@end

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZCerBottomView : UIView

@property (nonatomic ,assign) BOOL qyParm_isChallenge;

@property (nonatomic ,weak)id <XZCerBottomViewDelegate>delegate;

@property (strong, nonatomic) QYCLA_SPButton *qyParm_playBtn;

- (void)fail;

@end

NS_ASSUME_NONNULL_END
