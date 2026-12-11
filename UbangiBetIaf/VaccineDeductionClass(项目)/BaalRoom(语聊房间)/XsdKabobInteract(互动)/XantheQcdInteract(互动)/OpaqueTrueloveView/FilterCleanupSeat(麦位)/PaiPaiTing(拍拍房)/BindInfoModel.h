//
//Created by ESJsonFormatForMac on 24/08/20.
//

#import <Foundation/Foundation.h>

@class RelationshipInfo,BindingUsers;
@interface BindInfoModel : NSObject

@property (nonatomic, strong) NSArray *users;

@property (nonatomic, strong) RelationshipInfo *relationship_info;

@end
@interface RelationshipInfo : NSObject

@property (nonatomic, copy) NSString *relation_name;

@property (nonatomic, copy) NSString *add_days;

@property (nonatomic, assign) NSInteger intimate_value;

@end

@interface BindingUsers : NSObject

@property (nonatomic, copy) NSString *user_id;

@property (nonatomic, copy) NSString *avatar;

@property (nonatomic, copy) NSString *nickname;

@end

