

#import "QYCLA_OrderModel.h"

@implementation QYCLA_OrderModel

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass
{
     return @{
              @"skill_price" : XZOrderSkillPriceModel.class,
             };
}

+ (nullable NSDictionary<NSString *, id> *)modelCustomPropertyMapper
{
     return @{
         @"technician_id" : @[@"technician_id",@"order_technician_id"],
         @"skill_id" : @[@"skill_id",@"order_skill_id"]
             };
}

- (void)setRefund_category:(NSString *)refund_category {
    _refund_category = [refund_category isEqualToString:@"all"] ? @"全部退款" : @"部分退款";
}

- (NSString *)getStatusText:(NSInteger)order_status isPay:(BOOL)ispay {
    

    _rigthTitle = @"";


    switch (order_status) {
            
        case OrderStatusWaitUp:
            _order_statusText = @"待接单";
            break;
        case OrderStatusWaitService:
        case OrderStatusStartEarly:
            _order_statusText = @"待服务";
            _rigthTitle = @"退款";
            break;
        case OrderStatusGet:
            _order_statusText = @"陪伴中";
            _rigthTitle = @"退款";
            break;
        case OrderStatusTurndown:
        case OrderStatusUserWaitUp:
            _order_statusText = @"待确认";
            _rigthTitle = @"退款";
            break;
        case OrderStatusWaitEvaluation:
            _order_statusText = ispay ? @"待评价" : @"已完成";
            break;
        case OrderStatusCarry:
            _order_statusText = @"已完成";
            break;
        case OrderStatusCancel:
            _order_statusText = @"已取消";
            break;
        case OrderStatusRefuse:
            _order_statusText = @"已拒绝";
            break;
        case OrderStatusRefunding:
        case OrderStatusPlayCancel:
            _order_statusText = @"退款中";
            _rigthTitle = @"取消退款";
            break;
        case OrderStatusAppeal:
            _order_statusText = @"申诉中";
            break;
        case OrderStatusRefundCompleted:
            _order_statusText = @"退款完成";
            break;
        default:
            break;
    }
    
    return _order_statusText;
}




- (NSArray<NSDictionary *> *)getBottomTitleWithType:(NSInteger)type {
    _isPay = type == 0 ? YES : NO;
    NSArray *titles = @[];
    
    if (_order_status == OrderStatusWaitUp) {
        titles = type == 0 ? @[@{@"title" : @"取消订单",@"type" : @"1"}] : @[@{@"title" : @"接单",@"type" : @"0"},@{@"title" : @"拒绝",@"type" : @"1"}];
    } else if (_order_status == OrderStatusWaitService) {
        titles = type == 0 ? @[] : @[@{@"title" : @"立即服务",@"type" : @"0"}];
    } else if (_order_status == OrderStatusStartEarly ) {
        titles = type == 0 ? @[@{@"title" : @"同意服务",@"type" : @"0"},@{@"title" : @"拒绝服务",@"type" : @"1"}] : @[] ;
    } else if (_order_status == OrderStatusGet) {
        titles = type == 0 ? @[@{@"title" : @"确认完成",@"type" : @"0"}] : @[@{@"title" : @"提交结果",@"type" : @"0"}];
    } else if (_order_status == OrderStatusUserWaitUp) {
        titles = type == 0 ? @[@{@"title" : @"确认结果",@"type" : @"0"},@{@"title" : @"结果驳回",@"type" : @"1"}] : @[];
    } else if (_order_status == OrderStatusWaitEvaluation) {
        titles = type == 0 ? @[@{@"title" : @"再下一单",@"type" : @"0"},@{@"title" : @"待评价",@"type" : @"1"}] : @[];
    } else if (_order_status == OrderStatusTurndown) {
        titles = type == 0 ? @[] : @[@{@"title" : @"提交结果",@"type" : @"0"}];
    } else if (_order_status == OrderStatusCarry) {
        titles = type == 0 ? @[@{@"title" : @"再下一单",@"type" : @"0"},@{@"title" : @"查看评价",@"type" : @"0"}] : @[@{@"title" : @"查看评价",@"type" : @"0"}];
    } else if (_order_status == OrderStatusWaitPay) {
        titles = type == 0 ? @[@{@"title" : @"确认付款",@"type" : @"0"}] : @[];
    }
    return titles;
}


- (NSArray<NSDictionary *> *)getListTitleWithType:(NSInteger)type {
    _isPay = type == 0 ? YES : NO;
    NSArray *titles = @[];
    
    if (_order_status == OrderStatusWaitUp) {
        titles = type == 0 ? @[@{@"title" : @"取消订单",@"type" : @"1"}] : @[@{@"title" : @"接单",@"type" : @"0"},@{@"title" : @"拒绝接单",@"type" : @"1"}];
    } else if (_order_status == OrderStatusWaitService) {
        titles = type == 0 ? @[] : @[@{@"title" : @"开始陪伴",@"type" : @"0"}];
    } else if (_order_status == OrderStatusStartEarly ) {
        titles = type == 0 ? @[@{@"title" : @"同意服务",@"type" : @"0"},@{@"title" : @"拒绝服务",@"type" : @"1"}] : @[] ;
    } else if (_order_status == OrderStatusGet) {
        titles = type == 0 ? @[] : @[@{@"title" : @"陪伴完成",@"type" : @"0"}];
    } else if (_order_status == OrderStatusUserWaitUp) {
        titles = type == 0 ? @[@{@"title" : @"确认完成",@"type" : @"0"}] : @[];
    } else if (_order_status == OrderStatusWaitEvaluation) {
        titles = type == 0 ? @[@{@"title" : @"再下一单",@"type" : @"0"},@{@"title" : @"待评价",@"type" : @"1"}] : @[];
    } else if (_order_status == OrderStatusTurndown) {
        titles = type == 0 ? @[] : @[@{@"title" : @"提交结果",@"type" : @"0"}];
    } else if (_order_status == OrderStatusCarry) {
        titles = type == 0 ? @[@{@"title" : @"再下一单",@"type" : @"0"},@{@"title" : @"查看评价",@"type" : @"0"}] : @[@{@"title" : @"查看评价",@"type" : @"0"}];
    } else if (_order_status == OrderStatusWaitPay) {
        titles = type == 0 ? @[@{@"title" : @"确认付款",@"type" : @"0"}] : @[];
    }
    return titles;
}


- (NSInteger)getType {
    
    switch (_order_status) {
        case OrderStatusWaitUp:
            return 0;
            break;
        case OrderStatusWaitService:
        case OrderStatusStartEarly:
            return 1;
            break;
        case OrderStatusGet:
        case OrderStatusUserWaitUp:
        case OrderStatusTurndown:
            return 2;
            break;
        case OrderStatusWaitEvaluation:
        case OrderStatusCarry:
            return 3;
            
        default:
            break;
    }
    
    return 0;
}

- (BOOL)isShowHeader {
    
    BOOL isShow = YES;
    if (_order_status >= OrderStatusCancel && _order_status != OrderStatusStartEarly && _order_status != OrderStatusTurndown) {
        isShow = NO;
    }
    return isShow;
}


- (BOOL)isShowDetail {
    BOOL isShow = YES;
    NSArray *statusArr = @[@"4",@"5",@"6",@"12"];


    if ([statusArr containsObject:@(_order_status).stringValue]) {
        isShow = NO;
    }
    return isShow;
}

- (BOOL)isTk {
    BOOL isShow = YES;
    NSArray *statusArr = @[@"9",@"10",@"11",@"14"];


    if ([statusArr containsObject:@(_order_status).stringValue]) {
        isShow = NO;
    }
    return isShow;
}

- (void)setOrder_get_dot:(NSString *)order_get_dot {
    _order_get_dot = [NSString stringWithFormat:kHMD("%.2f"),order_get_dot.floatValue];

}

- (void)setOrder_dot:(NSString *)order_dot {
    _order_dot = [NSString stringWithFormat:kHMD("%.2f"),order_dot.floatValue];

}


- (NSString *)getTkStatus:(NSInteger)status ispay:(BOOL)isPay{
    
    switch (status) {
        case OrderStatusRefunding:
            return isPay ? @"等待大神处理" : @"退款申请处理";
            break;
        case OrderStatusPlayCancel:
            return isPay ? @"大神不同意退款" : @"请等待用户处理";
            break;
        case OrderStatusAppeal:
            return @"订单申诉中";
            break;
        case OrderStatusCancel:
            return @"订单已取消";
            break;
        case OrderStatusRefuse:
            return @"订单已拒绝";
            break;
            
        case OrderStatusRefundCompleted:
        {
            

            if ([_refund_status isEqualToString:kHMD("pass")]) {

                return kstrForMat(_refund_category, @"成功");
            } else if ([_refund_status isEqualToString:kHMD("deny")]) {

                return kstrForMat(_refund_category, @"失败");
            } else if ([_refund_status isEqualToString:kHMD("appeal")]) {

                return @"订单申诉中";
            }
        }
        default:
            break;
    }
    return @"";


}

- (NSArray *)getCardInfo {
    
    if (_order_status == OrderStatusRefunding) {
        return _isPay ? @[@"大神同意或超时未处理，系统将退款给您",@"如果大神拒绝，您可以修改退款申请后再次发起，\n大神将会重新处理"] : @[@"如果您同意，将直接按照用户的金额退款",@"如果您拒绝，用户可以申诉，通过客服介入处理",@"如果您逾期未处理，系统将自动按照客户填写金额\n进行退款"];
    } else if (_order_status == OrderStatusPlayCancel) {
        return @[kstrForMat(@"拒绝原因：",_refund_refuse_reason),kstrForMat(@"拒绝说明：",_refund_refuse_remark)];
    }
    return @[];
}

- (NSInteger)getCardHegith {
    
    CGSize size = [_refund_refuse_remark boundingRectWithSize:CGSizeMake(kWidth - 85, MAXFLOAT) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:[UIFont systemFontOfSize:12]} context:nil].size;
    
    if (_order_status == OrderStatusRefunding) {
        return _isPay ? 131 : 223;
    } else if (_order_status == OrderStatusPlayCancel) {
        return _isPay ? 165 + size.height : 115 + size.height;
    } else {
        return 0;
    }
}

- (NSInteger)getrefund_InfoHegith {
    
    CGSize size = [_refund_remark boundingRectWithSize:CGSizeMake(kWidth - 100, MAXFLOAT) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:kGlobelRegularFont(14)} context:nil].size;
    
    return 320 + size.height;
}

- (NSString *)getInfo {
    

    if ([_refund_status isEqualToString:kHMD("pass")]) {

        return [NSString stringWithFormat:@"该订单%@%@,%@%@退款%@",_order_coin,kCoinNameTechnician,_refund_coin,kCoinNameTechnician,_isPay ? @"已原路返还":@"已返还用户"];
    } else if ([_refund_status isEqualToString:kHMD("appeal")]) {

        return @"双方协商失败，请等待官方处理";
    } else if ([_refund_status isEqualToString:kHMD("admin")]) {

        return @"双方通过申诉，由官方接入完成该笔订单";
    }
    return @"";


}

- (NSString *)getTimeTip {
    



    
    switch (_order_status) {
        case OrderStatusRefunding:
        case OrderStatusPlayCancel:
        case OrderStatusAppeal:
            return @"提交时间";
            break;
        case OrderStatusRefundCompleted:
        {
            NSArray *arr = @[kHMD("pass"),kHMD("deny"),kHMD("appeal"),kHMD("admin")];

            if ([arr containsObject:_refund_status]) {
                return @"处理时间";
            }
            break;
        }
        default:
            break;
    }
    
    return @"";


}


@end


@implementation XZOrderSkillPriceModel


+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass
{
     return @{
              @"accompany_duration" : XZOrderSkillPriceModel.class,
             };
}

+ (nullable NSDictionary<NSString *, id> *)modelCustomPropertyMapper
{
     return @{
              @"skill_id" : @[@"id"]
             };
}
    

- (void)setAccompany_type:(NSString *)accompany_type {
    _accompany_type = accompany_type;
    
    _accompany_type_en = [accompany_type isEqualToString:@"连麦"] ? @"call" : @"voice";
}

@end
