

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef enum : NSUInteger {
    XZLeadStatusWait_challenge,
    XZLeadStatusWait_leader,
    XZLeadStatusChallenge_success,
    XZLeadStatusLeader_success,
    XZLeadStatusChallenge_failed,
    XZLeadStatusLeader_failed,
    XZLeadStatusLeader_check,
    XZLeadStatusLeader_over
} XZLeadStatus;

@interface QYCLA_LeadModel : NSObject




@property (nonatomic, assign) NSInteger music_lead_id;



@property (nonatomic, copy) NSString *leader_user_nickname;



@property (nonatomic, copy) NSString *music_name;



@property (nonatomic, copy) NSString *music_question_lyric;



@property (nonatomic, copy) NSString *my_status;

@property (nonatomic, assign) XZLeadStatus leader_status;




@property (nonatomic, copy) NSString *music_original_singer;



@property (nonatomic, copy) NSString *music_question_id;

@property (nonatomic, copy) NSString *leader_type;

@property (nonatomic, copy) NSString *music_lead_source;

@property (nonatomic, copy) NSString *music_id;

@property (nonatomic, copy) NSString *music_recommend_category;

@end

NS_ASSUME_NONNULL_END
