//
//Created by ESJsonFormatForMac on 24/08/19.
//

#import "PatterRelationModel.h"
@implementation PatterRelationModel

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass{
    return @{@"users" : [PatterUsers class]};
}


@end

@implementation PatterIntimateList

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass{
    return @{@"category" : [PatterCategory class]};
}


@end


@implementation PatterCategory


@end


@implementation PatterUsers


@end


