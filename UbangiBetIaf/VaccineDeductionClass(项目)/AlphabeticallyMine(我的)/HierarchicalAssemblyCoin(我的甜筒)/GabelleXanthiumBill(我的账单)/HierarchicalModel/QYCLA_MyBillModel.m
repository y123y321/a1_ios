



#import "QYCLA_MyBillModel.h"



@implementation YZEMyBillLogDetailModel

@end
@implementation QYCLA_MyBillModel

- (NSArray<YZEMyBillLogDetailModel *> *)detailArray{
    if (!_detailArray) {
        _detailArray = [NSArray array];
    }
    return _detailArray;
}

@end
