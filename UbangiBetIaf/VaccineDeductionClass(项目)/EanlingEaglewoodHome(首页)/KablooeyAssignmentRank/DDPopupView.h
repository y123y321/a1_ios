#import <UIKit/UIKit.h>

typedef void(^PopupSelectionHandler)(NSInteger selectedIndex);

@interface DDPopupView : UIView

/// 初始化弹窗
/// @param titles 选项标题数组
/// @param anchorView 需要相对定位的视图
/// @param handler 选择回调
- (instancetype)initWithTitles:(NSArray<NSString *> *)titles
                    anchorView:(UIView *)anchorView
               selectionHandler:(PopupSelectionHandler)handler;

/// 显示弹窗
- (void)show;

/// 隐藏弹窗
- (void)dismiss;

@end
