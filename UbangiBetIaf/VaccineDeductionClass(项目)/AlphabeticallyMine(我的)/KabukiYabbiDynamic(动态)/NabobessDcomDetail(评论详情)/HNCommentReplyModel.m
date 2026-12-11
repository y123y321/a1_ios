

#import "HNCommentReplyModel.h"

@implementation HNCommentReplyModel

- (void)setUser_birth:(NSString *)user_birth {
    _user_birth = user_birth;
    
    self.user_age = [user_birth qyFunc_returnAgeWithUserBirth];
  
}
@end
