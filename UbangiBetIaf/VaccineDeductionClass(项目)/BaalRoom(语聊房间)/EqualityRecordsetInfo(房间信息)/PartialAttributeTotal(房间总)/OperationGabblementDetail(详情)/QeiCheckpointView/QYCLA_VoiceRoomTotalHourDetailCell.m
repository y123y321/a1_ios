//
//  QYCLA_VoiceRoomTotalHourDetailCell.m
//  QYPUCT
//
//  Created by xgy on 7/12/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_VoiceRoomTotalHourDetailCell.h"
#import "QYCLA_VoiceRoomTotalDetailModel.h"



@interface QYCLA_VoiceRoomTotalHourDetailCell ()

@property (nonatomic, weak) UILabel *titleDateLabel;
@property (nonatomic, weak) UILabel *titleNowLabel;
@property (nonatomic, weak) UILabel *titleCountLabel;


@property (nonatomic, weak) UILabel *leftLabel;
@property (nonatomic, weak) UILabel *rightLabel;

@end

@implementation QYCLA_VoiceRoomTotalHourDetailCell

static NSString *const reuseId = @"QYCLA_VoiceRoomTotalHourDetailCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_VoiceRoomTotalHourDetailCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomTotalHourDetailCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    


    UILabel *titleLabel = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12) ];
    [self.contentView addSubview:titleLabel];
    self.titleDateLabel = titleLabel;
    
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.font = kGlobelRegularFont(14);
    qyParm_timeLabel.textColor = kTitleColor222;
    [self.contentView addSubview:qyParm_timeLabel];
    self.titleNowLabel = qyParm_timeLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.font = kGlobelRegularFont(14);
    detailLabel.textColor = kTitleColor222;
    [self.contentView addSubview:detailLabel];
    self.titleCountLabel = detailLabel;
    
    
    UILabel *titleLabel22 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(12) ];
    [self.contentView addSubview:titleLabel22];
    self.leftLabel = titleLabel22;

    UILabel *titleLabel2332 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(12) ];
    [self.contentView addSubview:titleLabel2332];
    self.rightLabel = titleLabel2332;
    titleLabel22.numberOfLines = titleLabel2332.numberOfLines = 0;
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.top.offset(8);
    }];
    
    [qyParm_timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(titleLabel);
        make.top.mas_equalTo(titleLabel.mas_bottom).offset(4);
    }];
    [detailLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(titleLabel);
        make.top.mas_equalTo(qyParm_timeLabel.mas_bottom).offset(4);
    }];
    
    [titleLabel22 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(titleLabel);
        make.top.mas_equalTo(detailLabel.mas_bottom).offset(4);
    }];

    [titleLabel2332 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kWidth/2-kMargin16);
        make.top.mas_equalTo(detailLabel.mas_bottom).offset(4);
    }];

    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceRoomTotalDetailHourModel *)model {
    
    NSInteger time = [NSString qyFunc_timeSwitchTimestamp:model.room_stat_time andFormatter:@"yyyy-MM-dd HH:mm:ss"];
    time  = time + 60*60;
    NSString * timeadd = [@(time).stringValue qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd HH:mm:ss"];
    
    self.titleDateLabel.text = [NSString stringWithFormat:@"%@-%@",model.room_stat_time,timeadd];
    
    self.titleNowLabel.text = kstrForMat(@"本小时流水：", model.room_stat_consume_coin);
    self.titleCountLabel.text = kstrForMat(@"进房人次：", model.room_stat_enter_user_count);
    
    self.leftLabel.text = [NSString stringWithFormat:@"付费老用户：%@\n付费新用户：%@",model.room_stat_old_user_count,model.room_stat_new_user_count];

    self.rightLabel.text = [NSString stringWithFormat:@"老用户消费：%@\n新用户消费：%@",model.room_stat_old_consume_coin,model.room_stat_new_consume_coin];

    
}


- (void)layoutSubviews {
    [super layoutSubviews];
}

@end
