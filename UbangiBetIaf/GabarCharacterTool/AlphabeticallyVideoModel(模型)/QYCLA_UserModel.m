



#import "QYCLA_UserModel.h"

@implementation QYCLA_UserModel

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

- (void)setUser_certification_flg:(NSString *)user_certification_flg {
    _user_certification_flg = user_certification_flg;
    
    if ([user_certification_flg isEqualToString:@"Y"]) {


        _certificationType = YZEUserCertificationSuccess;
    } else if ([user_certification_flg isEqualToString:@"N"]) {


        _certificationType = YZEUserCertificationNotSubmit;
    } else if ([user_certification_flg isEqualToString:@"C"]) {


        _certificationType = YZEUserCertificationReviewing;
    } else if ([user_certification_flg isEqualToString:@"R"]) {


        _certificationType = YZEUserCertificationRefuse;
    }
}


- (void)setUser_group_flg:(NSString *)user_group_flg {
    _user_group_flg = user_group_flg;
    if ([_user_group_flg isEqualToString:@"S"]) {


        _roleType = YZEUserRoleSuperAdmin;
    } else {
        _roleType = YZEUserRoleNormal;
    }
}

+ (nullable NSDictionary<NSString *, id> *)modelCustomPropertyMapper
{
     return @{
              @"user_nickname" : @[@"user_nickname",@"user_name"]
              
             };
}
YYCodingImplementation
@end

@implementation YZEUserTimModel

YYCodingImplementation

@end

@implementation YZEUserBubbleModel

YYCodingImplementation

@end


@implementation YZEPhonographModel


@end


