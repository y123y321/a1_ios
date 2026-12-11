



#import <Foundation/Foundation.h>
@class XZSystemModel;


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SystemBaseModel : NSObject
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *content;
@property (nonatomic, copy) NSString *target_url;
@property (nonatomic, copy) NSString *type;
@property (nonatomic, assign) YZEAppTargetType baseType;
@property (nonatomic, copy) NSString *update_time;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSString *target_id;

@property (nonatomic, copy) NSString *cover;
@property (nonatomic, copy) NSString *system_message_id;

@property (nonatomic, assign) NSInteger rowH;

@property (nonatomic, copy) NSString *user_system_message_extra;


@property (nonatomic, copy) NSArray<XZSystemModel *> *jsonArr;

@end

@interface XZSystemModel : NSObject

@property (nonatomic, copy) NSString *show_type;
@property (nonatomic, copy) NSString *show_info;
@property (nonatomic, copy) NSString *target_type;
@property (nonatomic, copy) NSString *show_target_info;
@property (nonatomic, assign) YZEAppTargetType baseType;

@end

@interface YZESystemMessageExtraModel : NSObject

@property (nonatomic, copy) NSString *text_flg;
@property (nonatomic, copy) NSString *text_color;
@property (nonatomic, copy) NSString *text_url;

@end


NS_ASSUME_NONNULL_END
