
#import "QYCLA_BubbleDecorationPreviewView.h"


@interface QYCLA_BubbleDecorationPreviewView ()

@end

@implementation QYCLA_BubbleDecorationPreviewView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
}

- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model {
    [super qyFunc_previewWithModel:model];
    
    
    
    if ([model.ornament_buy_category isEqualToString:kHMD("score")]) {


        
        if ([model.ornament_effective_day integerValue] < 0) {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@积分（永久）", model.ornament_sale_score] forState:UIControlStateNormal];
        } else {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@积分（%@天）", model.ornament_sale_score, model.ornament_effective_day] forState:UIControlStateNormal];
        }
        
    } else {
        
        if (model.ornament_subtitle.isNotBlank) {
            [self.qyParm_operationButton setImage:[UIImage new] forState:UIControlStateNormal];
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（永久）", model.ornament_subtitle] forState:UIControlStateNormal];
            return;
        }
        
        [self.qyParm_operationButton setImage:kLitCoinImage forState:UIControlStateNormal];

        [self.qyParm_operationButton setImageEdgeInsets:UIEdgeInsetsMake(0, -3, 0, 0)];
        [self.qyParm_operationButton setTitleEdgeInsets:UIEdgeInsetsMake(0, 3, 0, 0)];
        
        if ([model.ornament_effective_day integerValue] < 0) {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（永久）", model.ornament_sale_coin] forState:UIControlStateNormal];
        } else {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（%@天）", model.ornament_sale_coin, model.ornament_effective_day] forState:UIControlStateNormal];
        }
        
        
    }
    
}

- (void)qyFunc_operation {
    if ([self.model.ornament_buy_category isEqualToString:kHMD("nobility")]) {

        [Toast showTipsViewWithString:[NSString stringWithFormat:@"爵位等级为%@即可佩戴哦～",[self.model.ornament_subtitle substringWithRange:NSMakeRange(0, [self.model.ornament_subtitle length] - 2)]]];
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("ornament_id")] = self.model.ornament_id;

    
    [QYCLA_CommonRequestManager qyFunc_buyDecorationWithParameters:parameters qySucHandler:^(BOOL needUpdate){
        [self qyFunc_hideView];
        
        if (self.qyParm_oprationHandler) {
            self.qyParm_oprationHandler();
        }
    }];
}

@end
