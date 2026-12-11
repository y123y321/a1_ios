
#import "QYCLA_TTAPPLogModel.h"

@implementation QYCLA_TTAPPLogModel


+ (NSString *)whc_SqliteVersion {
    return kHMD("1.0");


}

+ (NSString *)whc_SqliteMainkey {
    return kHMD("wqw_id");

}

+ (NSString *)whc_SqlitePath{
    NSUserDefaults *defa = [NSUserDefaults standardUserDefaults];
    NSString *fold =  [defa stringForKey:kHMD("ttlogTime")];

    return [NSString stringWithFormat:@"%@/Library/WLog/%@/",NSHomeDirectory(),fold];
}






@end
