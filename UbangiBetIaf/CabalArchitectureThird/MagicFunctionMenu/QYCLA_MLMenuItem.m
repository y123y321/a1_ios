
#import "QYCLA_MLMenuItem.h"

@implementation QYCLA_MLMenuItem

- (instancetype)initWithDict:(NSDictionary *)qyParm_dict
{
    self = [super init];
    if (self) {
        self.title = [qyParm_dict objectForKey:kHMD("title")];

        self.imageName = [qyParm_dict objectForKey:kHMD("imageName")];

    }
    return self;
}

+ (instancetype)menuItemWithDict:(NSDictionary *)qyParm_dict
{
    return  [[QYCLA_MLMenuItem alloc] initWithDict:qyParm_dict];
}


@end
