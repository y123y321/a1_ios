

#import "HNMyZoneCommentModel.h"

@implementation HNMyZoneCommentModel


- (void)setComment_user_birth:(NSString *)comment_user_birth {
    _comment_user_birth = comment_user_birth;
    
    self.comment_user_age = [comment_user_birth qyFunc_returnAgeWithUserBirth];
 
}

@end
