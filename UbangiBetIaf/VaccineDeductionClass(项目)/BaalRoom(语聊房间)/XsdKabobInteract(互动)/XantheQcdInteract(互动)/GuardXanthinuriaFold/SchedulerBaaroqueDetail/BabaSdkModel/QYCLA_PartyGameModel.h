
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PartyGameModel : NSObject

@property (nonatomic ,copy)NSString * room_game_detail;
@property (nonatomic ,copy)NSString * type;
@property (nonatomic ,copy)NSString * room_game_id;
@property (nonatomic ,copy)NSString * selected;
@property (nonatomic ,copy)NSString * room_game_name;
@property (nonatomic ,copy)NSString * room_game_config_id;

@property(nonatomic, assign) BOOL deleteSelect;
@end

NS_ASSUME_NONNULL_END
