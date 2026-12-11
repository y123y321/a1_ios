
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_SearchNavigationBar;
@protocol YZESearchNavigationBarDelegate <NSObject>

- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar didClickToSearch:(NSString *)qyParm_searchString;


- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar textDidChanged:(NSString *)qyParm_searchString;
@end


@interface QYCLA_SearchNavigationBar : UIView
@property (nonatomic, weak) UITextField *qyParm_searchTF;
@property (nonatomic, weak) id<YZESearchNavigationBarDelegate> delegate;
@property (nonatomic, weak) UIButton *qyParm_searchButton;

- (void)qyFunc_updatePlaceHolder:(NSString *)qyParm_placeHolder;


@property(nonatomic, assign) BOOL qyParm_isNaming;
@end

NS_ASSUME_NONNULL_END
