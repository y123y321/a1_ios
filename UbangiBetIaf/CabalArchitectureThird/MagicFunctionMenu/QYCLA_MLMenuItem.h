
#import <UIKit/UIKit.h>

@interface QYCLA_MLMenuItem : NSObject



@property (nonatomic, copy) NSString *title;



@property (nonatomic, copy) NSString *imageName;



@property (nonatomic, strong) NSArray *qyParm_titls;



@property (nonatomic, strong) NSArray *imageNames;



@property (nonatomic, assign) CGFloat qyParm_fontSzie;



@property (nonatomic, strong) UIColor *titleColor;



@property (nonatomic, strong) UIColor *separatorColor;

- (instancetype)initWithDict:(NSDictionary *)qyParm_dict;
+ (instancetype)menuItemWithDict:(NSDictionary *)qyParm_dict;
@end
