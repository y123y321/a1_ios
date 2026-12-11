
#import "QYCLA_XZBossSelectView.h"
#import "QYCLA_XZBossDemandView.h"

@interface XZBossSelectCell : UITableViewCell

@property (strong, nonatomic) UILabel *centerLabel;

@end

@implementation XZBossSelectCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self initUI];
    }
    return self;
}

- (void)initUI {
    _centerLabel = [[UILabel alloc] init];
    _centerLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:_centerLabel];
    
    [_centerLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.contentView);
    }];
    
}

@end

@interface QYCLA_XZBossSelectView ()<UITableViewDelegate, UITableViewDataSource>

@property (strong, nonatomic) UITableView *tableView;


@end

@implementation QYCLA_XZBossSelectView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.tableView = [[UITableView alloc] init];
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    self.tableView.rowHeight = 36;
    [self.tableView registerClass:[XZBossSelectCell class] forCellReuseIdentifier:kHMD("XZBossSelectCell")];


    [self addSubview:self.tableView];
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    XZBossSelectCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZBossSelectCell")];


    
    if ([self.data[indexPath.row] isKindOfClass:[XZBossDemandModel class]]) {
        XZBossDemandModel *model = self.data[indexPath.row];
        cell.centerLabel.text = model.skill_name;
    } else {
        cell.centerLabel.text = self.data[indexPath.row];
    }
    
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.data.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (self.qyParm_cilkAction) {
        self.qyParm_cilkAction(self.data[indexPath.row]);
    }
    
}

- (void)setData:(NSArray *)data {
    _data = data;
    [self.tableView reloadData];
}

@end
