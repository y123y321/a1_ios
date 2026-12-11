
#import <UIKit/UIKit.h>
#import <JXCategoryView.h>


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWMusicListVC : UIViewController<JXCategoryListContentViewDelegate>



@property(nonatomic, weak) UIButton *qyParm_playBtn;


- (void)qyFunc_playUp ;
- (void)qyFunc_playDown ;

    
@end

NS_ASSUME_NONNULL_END
