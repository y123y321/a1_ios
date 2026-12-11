
#import <UIKit/UIKit.h>
#import "QYCLA_GiftClassModel.h"

NS_ASSUME_NONNULL_BEGIN
#define TMenuCell_Margin 6
#define TMenuView_Line_Width 0.5
#define TMenuView_Menu_Height 40

@interface YZEMenuCellData : NSObject
@property (nonatomic, strong) NSString *path;
@property (nonatomic, assign) BOOL isSelected;
@end

@interface YZEMenuCell : UICollectionViewCell
@property (nonatomic, strong) UIView *qyParm_menuView;
@property (nonatomic, strong) UIImageView *menu;
- (void)setData:(YZEMenuCellData *)data;

@property (nonatomic, strong) QYCLA_GiftClassModel *qyParm_classModel;

@end

@class QYCLA_MenuView;
@protocol YZEMenuViewDelegate <NSObject>
- (void)qyParm_menuView:(QYCLA_MenuView *)qyParm_menuView didSelectItemAtIndex:(NSInteger)index;
- (void)qyFunc_menuViewDidSendMessage:(QYCLA_MenuView *)qyParm_menuView;
@end

@interface QYCLA_MenuView : UIView
@property (nonatomic, strong) UIButton *qyParm_sendButton;
@property (nonatomic, strong) UICollectionView *qyParm_menuCollectionView;
@property (nonatomic, strong) UICollectionViewFlowLayout *qyParm_menuFlowLayout;
@property (nonatomic, weak) id<YZEMenuViewDelegate> delegate;
- (void)scrollToMenuIndex:(NSInteger)index;
- (void)setData:(NSMutableArray *)data;

- (void)setNewGiftData:(NSMutableArray *)data;
@end

NS_ASSUME_NONNULL_END
