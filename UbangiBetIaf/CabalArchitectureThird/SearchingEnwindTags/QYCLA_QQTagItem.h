

#import <UIKit/UIKit.h>
#define SelectColor  kColor(0xf4f5fa)
#define ShowColor  kColor(0xf4f5fa)

typedef NS_ENUM(NSInteger,QQTagStyle){
    QQTagStyleSlect = 0,
    QQTagStyleNone = 1,
    QQTagStyleEditNone = 2,
    QQTagStyleEditSlect = 3,

};
@class QYCLA_QQTagItem;



@protocol QQTagItemDelegate <NSObject>

- (void)QYCLA_QQTagItem:(QYCLA_QQTagItem *)QYCLA_QQTagItem;

@end

@interface QYCLA_QQTagItem :  UITextField<UITextFieldDelegate>

@property (nonatomic,assign) QQTagStyle qyParm_Style;
@property (nonatomic,assign) id<QQTagItemDelegate> qyParm_mydelagete;
@property(nonatomic) UIEdgeInsets qyParm_padding;
@property (nonatomic,strong) UIColor * qyParm_EditShowColor;
- (void)changeItemType:(QQTagStyle)tagType;
@end
