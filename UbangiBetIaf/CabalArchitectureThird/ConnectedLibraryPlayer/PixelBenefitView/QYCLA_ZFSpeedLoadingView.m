
#import "QYCLA_ZFSpeedLoadingView.h"
#import "QYCLA_ZFNetworkSpeedMonitor.h"
#import "UIView+NewTT_ZFFrame.h"
#import "ZFPlayer.h"

@interface QYCLA_ZFSpeedLoadingView ()

@property (nonatomic, strong) QYCLA_ZFNetworkSpeedMonitor *qyParm_speedMonitor;

@end

@implementation QYCLA_ZFSpeedLoadingView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self initialize];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)aDecoder {
    if (self = [super initWithCoder:aDecoder]) {
        [self initialize];
    }
    return self;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    [self initialize];
}

- (void)initialize {
    self.userInteractionEnabled = NO;
    [self addSubview:self.loadingView];
    [self addSubview:self.qyParm_speedTextLabel];
    [self.qyParm_speedMonitor startNetworkSpeedMonitor];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(networkSpeedChanged:) name:ZFDownloadNetworkSpeedNotificationKey object:nil];
}

- (void)dealloc {
    [self.qyParm_speedMonitor stopNetworkSpeedMonitor];
    [[NSNotificationCenter defaultCenter] removeObserver:self name:ZFDownloadNetworkSpeedNotificationKey object:nil];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat min_x = 0;
    CGFloat min_y = 0;
    CGFloat min_w = 0;
    CGFloat min_h = 0;
    CGFloat min_view_w = self.qyParm_zf_width;
    CGFloat min_view_h = self.qyParm_zf_height;
    
    min_w = min_view_w;
    min_h = min_view_h;
    
    min_w = 44;
    min_h = min_w;
    min_x = (min_view_w - min_w) / 2;
    min_y = (min_view_h - min_h) / 2 - 10;
    self.loadingView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = 0;
    min_y = self.loadingView.qyParm_zf_bottom+5;
    min_w = min_view_w;
    min_h = 20;
    self.qyParm_speedTextLabel.frame = CGRectMake(min_x, min_y, min_w, min_h);
}

- (void)networkSpeedChanged:(NSNotification *)sender {
    NSString *downloadSpped = [sender.userInfo objectForKey:ZFNetworkSpeedNotificationKey];
    self.qyParm_speedTextLabel.text = downloadSpped;
}

- (void)startAnimating {
    [self.loadingView startAnimating];
    self.hidden = NO;
}

- (void)stopAnimating {
    [self.loadingView stopAnimating];
    self.hidden = YES;
}

- (UILabel *)qyParm_speedTextLabel {
    if (!_qyParm_speedTextLabel) {
        _qyParm_speedTextLabel = [UILabel new];
        _qyParm_speedTextLabel.textColor = [UIColor whiteColor];
        _qyParm_speedTextLabel.font = [UIFont systemFontOfSize:12.0];
        _qyParm_speedTextLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _qyParm_speedTextLabel;
}

- (QYCLA_ZFNetworkSpeedMonitor *)qyParm_speedMonitor {
    if (!_qyParm_speedMonitor) {
        _qyParm_speedMonitor = [[QYCLA_ZFNetworkSpeedMonitor alloc] init];
    }
    return _qyParm_speedMonitor;
}

- (QYCLA_ZFLoadingView *)loadingView {
    if (!_loadingView) {
        _loadingView = [[QYCLA_ZFLoadingView alloc] init];
        _loadingView.lineWidth = 0.8;
        _loadingView.duration = 1;
        _loadingView.qyParm_hidesWhenStopped = YES;
    }
    return _loadingView;
}

@end
