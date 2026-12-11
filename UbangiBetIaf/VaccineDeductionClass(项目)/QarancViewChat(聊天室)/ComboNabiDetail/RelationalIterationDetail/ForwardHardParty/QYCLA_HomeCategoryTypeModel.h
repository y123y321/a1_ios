



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HomeCategoryTypeModel : NSObject

@property (nonatomic, copy) NSString *party_tag_bg;


@property (nonatomic, copy) NSString *party_category_id;
@property (nonatomic, copy) NSString *party_name;

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *location;
@property (nonatomic, copy) NSString *category;
@property (nonatomic, assign) BOOL isSelect;

+ (instancetype)qyFunc_modelWihTitle:(NSString *)title location:(NSString *)location category:(NSString *)category;
@end

NS_ASSUME_NONNULL_END
