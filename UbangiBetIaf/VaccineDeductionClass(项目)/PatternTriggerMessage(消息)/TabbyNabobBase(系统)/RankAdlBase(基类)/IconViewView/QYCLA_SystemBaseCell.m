
#import "QYCLA_SystemBaseCell.h"
#import "QYCLA_SystemBaseModel.h"
#import "QYCLA_SystemBaseLayout.h"


@interface QYCLA_SystemBaseCell ()

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@property (nonatomic, weak) UIButton *qyParm_acceptButton;
@property (nonatomic, weak) UIButton *qyParm_refuseButton;
@property (nonatomic, strong) QYCLA_SystemBaseLayout *layout;

@end


static NSString * const reuseId = @"QYCLA_SystemBaseCell";
@implementation QYCLA_SystemBaseCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_SystemBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_SystemBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.backgroundColor = kBackgroundColor;
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}


- (void)qyFunc_setUpCell {
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelMediumFont(14);
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textColor = kTitleColor999;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    [containerView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    qyParm_contentLabel.textColor = kTitleColor999;
    qyParm_contentLabel.font = kGlobelRegularFont(12);
    qyParm_contentLabel.numberOfLines = 0;
    [containerView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    UIButton *qyParm_acceptButton = [[UIButton alloc] init];
    [qyParm_acceptButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_acceptButton.titleLabel.font = kGlobelRegularFont(10);
    [qyParm_acceptButton addTarget:self action:@selector(qyFunc_accept) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_acceptButton];
    self.qyParm_acceptButton = qyParm_acceptButton;
    
    UIButton *qyParm_refuseButton = [[UIButton alloc] init];
    [qyParm_refuseButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_refuseButton.titleLabel.font = kGlobelRegularFont(10);
    [qyParm_refuseButton addTarget:self action:@selector(qyFunc_refuse) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_refuseButton];
    self.qyParm_refuseButton = qyParm_refuseButton;
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SystemBaseLayout *)layout {
    self.layout = layout;
    
    self.titleLabel.text = layout.qyParm_baseModel.title;
    
    self.qyParm_timeLabel.text = [layout.qyParm_baseModel.update_time qyFunc_returnDateFromTimeStamp];
    
    if (layout.content.isNotBlank) {
        self.qyParm_contentLabel.hidden = NO;
        self.qyParm_contentLabel.text = layout.content;
        NSMutableAttributedString *att = [QYCLA_YZEGlobalTool qyFunc_markString:layout.content color:kTitleColor999 font:kGlobelRegularFont(12)];
        YYTextLayout *layout2 = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(self.layout.qyParm_contentLayout.size.width, MAXFLOAT)] text:att];
        self.qyParm_contentLabel.textLayout = layout2;
        
        if (layout.qyParm_baseModel.baseType == YZEAppTargetTechnician || layout.qyParm_baseModel.baseType == YZEAppTargetTechnicianSayHi) {
            NSArray *arr = [NSArray yy_modelArrayWithClass:[YZESystemMessageExtraModel class] json:layout.qyParm_baseModel.user_system_message_extra];
            if (arr.count > 0) {

                NSMutableAttributedString *att = [QYCLA_YZEGlobalTool qyFunc_markString:layout.content color:kTitleColor999 font:kGlobelRegularFont(12)];
                for (YZESystemMessageExtraModel *model in arr) {
                    if ([layout.content containsString:model.text_flg]) {
                        NSMutableAttributedString *protocol = [[NSMutableAttributedString alloc] initWithString:model.text_flg];
                        protocol.yy_font = kGlobelRegularFont(12);
                        protocol.yy_color = [UIColor colorWithHexString:model.text_color];
                        if (layout.qyParm_baseModel.baseType == YZEAppTargetTechnician) {
                            [protocol yy_setTextHighlightRange:[protocol.string rangeOfString:protocol.string] color:[UIColor colorWithHexString:model.text_color] backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
                                [QYCLA_YZEGlobalTool qyFunc_pushWebVC: model.text_url];

                            }];
                        }
                        [att replaceCharactersInRange:[layout.content rangeOfString:model.text_flg] withAttributedString:protocol];
                    }
                }
                YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(self.layout.qyParm_contentLayout.size.width - kScaleWidth(20), MAXFLOAT)] text:att];
                self.qyParm_contentLabel.textLayout = layout;
            }
        }
    } else {
        self.qyParm_contentLabel.hidden = YES;
        self.qyParm_contentLabel.text = @"";


    }
    
    if (layout.qyParm_baseModel.baseType == YZEAppTargetOrganizationInvite) {
           
       
           
           if ([layout.qyParm_baseModel.status isEqualToString:@"C"]) {




               
               self.qyParm_acceptButton.hidden = NO;
               self.qyParm_refuseButton.hidden = NO;
               
               self.qyParm_acceptButton.userInteractionEnabled = YES;
               self.qyParm_refuseButton.userInteractionEnabled = YES;
               
               [self.qyParm_acceptButton setTitle:@"接受" forState:UIControlStateNormal];
               self.qyParm_acceptButton.backgroundColor = kThemeColor;
               [self.qyParm_refuseButton setTitle:@"拒绝" forState:UIControlStateNormal];
               self.qyParm_refuseButton.backgroundColor = kThemeColor2;
               
               
           } else if ([layout.qyParm_baseModel.status isEqualToString:@"Y"]) {




             
               
               self.qyParm_acceptButton.hidden = NO;
               self.qyParm_refuseButton.hidden = YES;
               
               self.qyParm_acceptButton.userInteractionEnabled = NO;
               self.qyParm_refuseButton.userInteractionEnabled = NO;
               
               [self.qyParm_acceptButton setTitle:@"已接受" forState:UIControlStateNormal];
               self.qyParm_acceptButton.backgroundColor = kColor(0xDDDDDD);
               [self.qyParm_refuseButton setTitle:@"" forState:UIControlStateNormal];




               self.qyParm_refuseButton.backgroundColor = kColor(0xDDDDDD);
               
               
           } else if ([layout.qyParm_baseModel.status isEqualToString:@"N"]) {




                      
                self.qyParm_acceptButton.hidden = YES;
                self.qyParm_refuseButton.hidden = NO;
               
               self.qyParm_acceptButton.userInteractionEnabled = NO;
               self.qyParm_refuseButton.userInteractionEnabled = NO;
                
                [self.qyParm_acceptButton setTitle:@"" forState:UIControlStateNormal];




                self.qyParm_acceptButton.backgroundColor = kColor(0xDDDDDD);
                [self.qyParm_refuseButton setTitle:@"已拒接" forState:UIControlStateNormal];
                self.qyParm_refuseButton.backgroundColor = kColor(0xDDDDDD);
             
           } else if ([layout.qyParm_baseModel.status isEqualToString:@"0"]) {




             
               self.qyParm_acceptButton.hidden = NO;
               self.qyParm_refuseButton.hidden = YES;
               
               self.qyParm_acceptButton.userInteractionEnabled = NO;
               self.qyParm_refuseButton.userInteractionEnabled = NO;
               
               [self.qyParm_acceptButton setTitle:@"已过期" forState:UIControlStateNormal];
               self.qyParm_acceptButton.backgroundColor = kColor(0xDDDDDD);
               [self.qyParm_refuseButton setTitle:@"" forState:UIControlStateNormal];




               self.qyParm_refuseButton.backgroundColor = kColor(0xDDDDDD);
               
           }
       } else {
           self.qyParm_acceptButton.hidden = YES;
           self.qyParm_refuseButton.hidden = YES;
           
           self.qyParm_acceptButton.userInteractionEnabled = NO;
           self.qyParm_refuseButton.userInteractionEnabled = NO;
           
           [self.qyParm_acceptButton setTitle:@"" forState:UIControlStateNormal];




           self.qyParm_acceptButton.backgroundColor = kColor(0xDDDDDD);
           [self.qyParm_refuseButton setTitle:@"" forState:UIControlStateNormal];




           self.qyParm_refuseButton.backgroundColor = kColor(0xDDDDDD);
       }
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}


- (void)qyFunc_accept {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("system_message_id")] = self.layout.qyParm_baseModel.system_message_id;

    
    self.qyParm_acceptButton.userInteractionEnabled = NO;
    self.qyParm_refuseButton.userInteractionEnabled = NO;
 
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/message/acceptOrganization") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        QYCLA_SystemBaseModel *qyParm_baseModel = self.layout.qyParm_baseModel;
        
        qyParm_baseModel.status = @"Y";




        
        [self.layout qyFunc_layoutWithModel:qyParm_baseModel];
        
        [self qyFunc_setCellDataWithLayout:self.layout];
        
        NSString *message = [NSString stringWithFormat:@"%@", [responseObject valueForKey:@"m"]];
        [Toast showTipsViewWithString:message];

    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        self.qyParm_acceptButton.userInteractionEnabled = YES;
        self.qyParm_refuseButton.userInteractionEnabled = YES;
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        self.qyParm_acceptButton.userInteractionEnabled = YES;
        self.qyParm_refuseButton.userInteractionEnabled = YES;
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
}

- (void)qyFunc_refuse {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
       parameters[kHMD("system_message_id")] = self.layout.qyParm_baseModel.system_message_id;

       
    self.qyParm_acceptButton.userInteractionEnabled = NO;
    self.qyParm_refuseButton.userInteractionEnabled = NO;

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/message/rejectOrganization") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

     
        QYCLA_SystemBaseModel *qyParm_baseModel = self.layout.qyParm_baseModel;
       
        qyParm_baseModel.status = @"N";




       
        [self.layout qyFunc_layoutWithModel:qyParm_baseModel];
       
        [self qyFunc_setCellDataWithLayout:self.layout];
       
        NSString *message = [NSString stringWithFormat:@"%@", [responseObject valueForKey:@"m"]];
        [Toast showTipsViewWithString:message];

    } otherCodeHandler:^(id  _Nonnull responseObject) {
       
        self.qyParm_acceptButton.userInteractionEnabled = YES;
        self.qyParm_refuseButton.userInteractionEnabled = YES;
       
    } qyFiaHandler:^(NSError * _Nonnull error) {
       
        self.qyParm_acceptButton.userInteractionEnabled = YES;
        self.qyParm_refuseButton.userInteractionEnabled = YES;
       
    } qyParm_endRefresh:^{
       
    } showLoading:NO];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.containerView.frame = self.layout.qyParm_containerLayout;
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    self.titleLabel.frame = self.layout.qyParm_titleLayout;
    self.qyParm_timeLabel.frame = self.layout.qyParm_timeLayout;
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLayout;
    
    self.qyParm_acceptButton.frame = self.layout.qyParm_acceptButtonLayout;
    [self.qyParm_acceptButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_acceptButton.height * 0.5];
    
    self.qyParm_refuseButton.frame = self.layout.qyParm_refuseButtonLayout;
    [self.qyParm_refuseButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_refuseButton.height * 0.5];
}

@end
