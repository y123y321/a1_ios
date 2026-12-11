
#import "QYCLA_XZOrderDetailBottomView.h"
#import "QYCLA_PublicLabel.h"

@interface QYCLA_XZOrderDetailBottomView ()

@property (strong, nonatomic) IBOutletCollection(PublicButton) NSArray <PublicButton *>*qyParm_buttons;


@end

@implementation QYCLA_XZOrderDetailBottomView

lgf_XibViewForM(QYCLA_XZOrderDetailBottomView, kHMD("NewTT_XZOrderDetailBottomView"));


- (void)setArr:(NSArray *)arr {
    
    [arr enumerateObjectsUsingBlock:^(NSDictionary *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [_qyParm_buttons[idx] setTitle:obj[kHMD("title")] forState:(UIControlStateNormal)];

        _qyParm_buttons[idx].type = [obj[@"type"] intValue];

        _qyParm_buttons[idx].hidden = NO;
    }];
    
    if (arr.count != _qyParm_buttons.count) {
        _qyParm_buttons.lastObject.hidden = YES;
    }
}


- (IBAction)qyParm_cilkAction:(UIButton *)sender {
    if (_delegate && [_delegate respondsToSelector:@selector(bottomViewcilkActionWithTypeTitle:)]) {
        [_delegate bottomViewcilkActionWithTypeTitle:sender.currentTitle];
    }
}


@end
