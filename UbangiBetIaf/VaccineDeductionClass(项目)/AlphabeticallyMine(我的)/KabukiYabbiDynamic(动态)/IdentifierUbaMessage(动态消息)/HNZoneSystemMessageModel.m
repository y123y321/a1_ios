

#import "HNZoneSystemMessageModel.h"

@implementation HNZoneSystemMessageModel
- (void)setSend_user_birth:(NSString *)send_user_birth {
    _send_user_birth = send_user_birth;
    
    self.send_user_age = [send_user_birth qyFunc_returnAgeWithUserBirth];
    
 
}
@end

@implementation HNZoneMessageExtraModel

@end
