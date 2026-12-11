//  github地址：https://github.com/WellsYC/QYCLA_YCMenuView
//  简书地址：https://www.jianshu.com/u/f853cbc68abb

#import <UIKit/UIKit.h>

@class YCMenuAction;
@interface QYCLA_YCMenuView : UIView
@property (nonatomic,assign) CGFloat                        qyParm_cornerRaius;
@property (nonatomic,strong) UIColor                       *separatorColor;
@property (nonatomic,strong) UIColor                       *qyParm_menuColor;
@property (nonatomic,assign) CGFloat                        qyParm_menuCellHeight;
@property (nonatomic,assign) NSInteger                      maxDisplayCount;
@property (nonatomic,assign,getter = isShadowShowing)BOOL   qyParm_isShowShadow;
@property (nonatomic,assign)  BOOL                          qyParm_dismissOnselected;
@property (nonatomic,assign)  BOOL                          qyParm_dismissOnTouchOutside;
@property (nonatomic,assign)  UIFont                        *qyParm_textFont;
@property (nonatomic,strong)  UIColor                       *textColor;
@property (nonatomic,assign)  CGFloat                       offset;

@property(nonatomic,assign)BOOL                qyParm_isReverse;
@property(nonatomic,assign)BOOL                needBackView;

+ (instancetype)menuWithActions:(NSArray<YCMenuAction *> *)actions width:(CGFloat)width atPoint:(CGPoint)point;
+ (instancetype)menuWithActions:(NSArray<YCMenuAction *> *)actions width:(CGFloat)width relyonView:(id)view;
- (void)show;
- (void)dismiss;
- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;
- (void)reloadData;
@end

@interface YCMenuAction : NSObject
@property (nonatomic, readonly) NSString      *title;
@property (nonatomic, readonly) UIImage       *image;
@property (nonatomic,copy, readonly) void (^handler)(YCMenuAction *action);
+ (instancetype)actionWithTitle:(NSString *)title image:(UIImage *)image handler:(void (^)(YCMenuAction *action))handler;

@property (nonatomic, strong) UIImage       *qyParm_defaultImg;
- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;
@end




