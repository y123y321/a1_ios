



#import "QYCLA_BaseGiftDetailModel.h"

@implementation QYCLA_BaseGiftDetailModel
- (NSMutableArray<GiftCoordinateModel *> *)pointArr{
    if (!_pointArr) {
        _pointArr = [NSMutableArray array];
    }
    return _pointArr;
}
@end



@implementation GiftCoordinateModel

- (NSMutableArray<GiftCoordinateModel *> *)pointArr{
    if (!_pointArr) {
        _pointArr = [NSMutableArray array];
    }
    return _pointArr;
}
- (NSMutableArray<CALayer *> *)imgLayerArr{
    if (!_imgLayerArr) {
        _imgLayerArr = [NSMutableArray array];
    }
    return _imgLayerArr;
}
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("model"):[QYCLA_BaseGiftDetailModel class]};


}
@end
