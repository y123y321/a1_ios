



#import "QYCLA_UserDetailModel.h"
#import "QYCLA_EditAlbumModel.h"
@implementation QYCLA_UserDetailModel

- (void)setUser_gender:(NSString *)user_gender {
    _user_gender = user_gender;
    
    if ([user_gender isEqualToString:kHMD("unset")]) {


        _gender_type = YZEUserGenderUnset;
    } else if ([user_gender isEqualToString:kMale]) {


        _gender_type = YZEUserGenderMale;
    } else if ([user_gender isEqualToString:kFemale]) {


        _gender_type = YZEUserGenderFemale;
    } else {
        _gender_type = YZEUserGenderUnset;
    }
    
}

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("images") : [QYCLA_EditAlbumModel class]};

}

YYCodingImplementation

@end
