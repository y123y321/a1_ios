
#import "QYCLA_FollowAndFansController.h"
#import "QYCLA_UserRelationBaseCell.h"
@interface QYCLA_FollowAndFansController ()
@property (nonatomic, assign) NSInteger page;
@end

@implementation QYCLA_FollowAndFansController

- (NSString *)qyFunc_locationType {
    return @"";




}

- (void)viewDidLoad {
    
   
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    
    
    
}


- (void)qyFunc_getData{
    
    self.parameters[kHMD("location")] = [self qyFunc_locationType];

    self.parameters[kHMD("to_user_id")] = self.user_id;

   
    [super qyFunc_getData];
    
   
}



@end
