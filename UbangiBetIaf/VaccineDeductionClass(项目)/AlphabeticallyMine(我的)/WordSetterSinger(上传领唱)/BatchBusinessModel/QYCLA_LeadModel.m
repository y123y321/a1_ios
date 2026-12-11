

#import "QYCLA_LeadModel.h"

@implementation QYCLA_LeadModel

- (void)setMy_status:(NSString *)my_status {
    

    _my_status = my_status;
    if ([my_status isEqualToString:kHMD("wait_challenge")]) {

        _leader_status = XZLeadStatusWait_challenge;
        _leader_type = @"";


    } else if ([my_status isEqualToString:kHMD("wait_leader")]) {

        _leader_status = XZLeadStatusWait_leader;
        _leader_type = @"";


    }else if ([my_status isEqualToString:kHMD("challenge_success")]) {

        _leader_status = XZLeadStatusChallenge_success;
        _leader_type = @"挑战成功";
    }else if ([my_status isEqualToString:kHMD("leader_success")]) {

        _leader_status = XZLeadStatusLeader_success;
        _leader_type = @"领唱成功";
    }else if ([my_status isEqualToString:kHMD("challenge_failed")]) {

        _leader_status = XZLeadStatusChallenge_failed;
        _leader_type = @"挑战失败";
    }else if ([my_status isEqualToString:kHMD("leader_failed")]) {

        _leader_status = XZLeadStatusLeader_failed;
        _leader_type = @"领唱失败";
    }else if ([my_status isEqualToString:kHMD("leader_check")]) {

        _leader_status = XZLeadStatusLeader_check;
        _leader_type = @"审核中";
    }else if ([my_status isEqualToString:kHMD("leader_over")]) {

        _leader_type = @"领唱已被\n挑战成功";
        _leader_status = XZLeadStatusLeader_over;
    }
}


@end
