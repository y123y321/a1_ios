



#import "QYCLA_UserCertificationModel.h"

@implementation QYCLA_UserCertificationModel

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

@end
