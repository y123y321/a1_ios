
#import <UIKit/UIKit.h>
typedef enum : NSUInteger {
    


    GHCustomAlertViewPositionType_bottom = 1,
    


    GHCustomAlertViewPositionType_center,
    


    GHCustomAlertViewPositionType_top
    
} GHCustomAlertViewPositionType;


typedef enum : NSUInteger {
    


    GHCustomAlertViewButtonType_cancel = 1,
    


    GHCustomAlertViewButtonType_sure,
    
} GHCustomAlertViewButtonType;

typedef void (^GHCustomAlertViewTimeBlock)(NSString *time);

@interface QYCLA_GHCustomAlertView : UIView
@property (nonatomic , copy) void (^showFinish)(void);
@property (nonatomic , copy) void (^qyParm_dimissFinish)(void);
@property (nonatomic , assign) GHCustomAlertViewPositionType qyParm_positionType;
@property (nonatomic , assign) CGFloat qyParm_alertHeight;
@property (nonatomic , copy) NSString *qyParm_alertTitle;
@property (nonatomic , copy) GHCustomAlertViewTimeBlock qyParm_timeBlock;
@property (nonatomic , strong) UIView *contentView;
@property (nonatomic , strong) UIView *line;
@property (nonatomic , strong) UILabel *title;



@property (nonatomic , strong) UIButton *cancel;



@property (nonatomic , strong) UIButton *qyParm_sure;
- (void)setupDefault;
- (void)show;
- (void)dismiss;
@end
