



#import "QYCLA_SegmentTitleModel.h"

@implementation QYCLA_SegmentTitleModel

+ (instancetype)qyFunc_modelWithTitle:(NSString *)title className:(NSString *)className {
    
    QYCLA_SegmentTitleModel *model = [[QYCLA_SegmentTitleModel alloc] init];
    model.title = title;
    model.className = className;
    return model;
}

@end
