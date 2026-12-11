



#import "QYCLA_SonRankSegmentTitleModel.h"

@implementation QYCLA_SonRankSegmentTitleModel

+ (instancetype)qyFunc_modelWithTitle:(NSString *)title className:(NSString *)className {
    
    QYCLA_SonRankSegmentTitleModel *model = [[QYCLA_SonRankSegmentTitleModel alloc] init];
    model.title = title;
    model.className = className;
    return model;
}

- (NSArray *)allCategories {
    NSMutableArray *arr = [NSMutableArray array];
    [arr addObject:self];
    if (self.subcategories.count) {
        [arr addObjectsFromArray:self.subcategories];
    }
    return arr.copy;
}
@end
