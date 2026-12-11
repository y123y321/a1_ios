
#import "JPGiftModel.h"

@implementation JPGiftModel

- (NSString *)giftKey {
    return [NSString stringWithFormat:@"%@%@%@%@%@",self.userName,self.sendUserName,self.giftName,self.giftId,self.bxKey];
}

@end

