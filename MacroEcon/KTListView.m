//
//  KTListView.m
//  MacroEcon
//
//  Created by Michael Spade on 5/21/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "KTListView.h"
#import "CustomBackground.h"
#import "FormulaCell.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface KTListView ()<GADBannerViewDelegate>
{
    NSArray *definitionsList;
    NSArray *definitionsDetailsList;
}
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation KTListView

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    self.tableView.separatorColor = [UIColor clearColor];
    self.tableView.rowHeight = 66.0;
    
    definitionsList = [NSArray arrayWithObjects:
                       NSLocalizedString(@"Aggregate Demand",@"Aggregate Demand"),
                       NSLocalizedString(@"Aggregate Demand (AD) Curve",@"Aggregate Demand (AD) Curve"),
                       NSLocalizedString(@"Aggregate Supply (AS)",@"Aggregate Supply (AS)"),
                       NSLocalizedString(@"Aggregate Supply (AS) Curve",@"Aggregate Supply (AS) Curve"),
                       NSLocalizedString(@"Allocative Efficiency",@"Allocative Efficiency"),
                       NSLocalizedString(@"Budget Constraint",@"Budget Constraint"),
                       NSLocalizedString(@"Command Economy",@"Command Economy"),
                       NSLocalizedString(@"Comparative Advantage",@"Comparative Advantage"),
                       NSLocalizedString(@"Consumer Price Index",@"Consumer Price Index"),
                       NSLocalizedString(@"Consumer Surplus",@"Consumer Surplus"),
                       NSLocalizedString(@"Constant Unitary Elasticity",@"Constant Unitary Elasticity"),
                       NSLocalizedString(@"Core Inflation Index",@"Core Inflation Index"),
                       NSLocalizedString(@"Cross-price Elasticity of Demand",@"Cross-price Elasticity of Demand"),
                       NSLocalizedString(@"Deadweight Loss",@"Deadweight Loss"),
                       NSLocalizedString(@"Deflation",@"Deflation"),
                       NSLocalizedString(@"Demand",@"Demand"),
                       NSLocalizedString(@"Demand Curve",@"Demand Curve"),
                       NSLocalizedString(@"Demand Schedule",@"Demand Schedule"),
                       NSLocalizedString(@"Division of Labor",@"Division of Labor"),
                       NSLocalizedString(@"Economics",@"Economics"),
                       NSLocalizedString(@"Economic Surplus",@"Economic Surplus"),
                       NSLocalizedString(@"Economies of Scale",@"Economies of Scale"),
                       NSLocalizedString(@"Elastic Demand",@"Elastic Demand"),
                       NSLocalizedString(@"Elastic Supply",@"Elastic Supply"),
                       NSLocalizedString(@"Elasticity",@"Elasticity"),
                       NSLocalizedString(@"Elasticity of Savings",@"Elasticity of Savings"),
                       NSLocalizedString(@"Equilibrium",@"Equilibrium"),
                       NSLocalizedString(@"Equilibrium Price",@"Equilibrium Price"),
                       NSLocalizedString(@"Equilibrium Quantity",@"Equilibrium Quantity"),
                       NSLocalizedString(@"Excess Demand",@"Excess Demand"),
                       NSLocalizedString(@"Excess Supply",@"Excess Supply"),
                       NSLocalizedString(@"Exchange Rate",@"Exchange Rate"),
                       NSLocalizedString(@"Exports",@"Exports"),
                       NSLocalizedString(@"Factors of Production",@"Factors of Production"),
                       NSLocalizedString(@"Fiscal Policy",@"Fiscal Policy"),
                       NSLocalizedString(@"GDP Deflator",@"GDP Deflator"),
                       NSLocalizedString(@"GDP Per Capita",@"GDP Per Capita"),
                       NSLocalizedString(@"Globalization",@"Globalization"),
                       NSLocalizedString(@"Goods and Services Market",@"Goods and Services Market"),
                       NSLocalizedString(@"Gross Domestic Product",@"Gross Domestic Product"),
                       NSLocalizedString(@"Gross National Product",@"Gross National Product"),
                       NSLocalizedString(@"Hyperinflation",@"Hyperinflation"),
                       NSLocalizedString(@"Imports",@"Imports"),
                       NSLocalizedString(@"Inelastic Demand",@"Inelastic Demand"),
                       NSLocalizedString(@"Inelastic Supply",@"Inelastic Supply"),
                       NSLocalizedString(@"Inferior Good",@"Inferior Good"),
                       NSLocalizedString(@"Infinite Elasticity",@"Infinite Elasticity"),
                       NSLocalizedString(@"Inflation",@"Inflation"),
                       NSLocalizedString(@"Interest Rate",@"Interest Rate"),
                       NSLocalizedString(@"International Price Index",@"International Price Index"),
                       NSLocalizedString(@"Keynes’ Law",@"Keynes’ Law"),
                       NSLocalizedString(@"Labor Market",@"Labor Market"),
                       NSLocalizedString(@"Law of Demand",@"Law of Demand"),
                       NSLocalizedString(@"Law of Diminishing Marginal Utility",@"Law of Diminishing Marginal Utility"),
                       NSLocalizedString(@"Law of Diminishing Returns",@"Law of Diminishing Returns"),
                       NSLocalizedString(@"Law of Supply",@"Law of Supply"),
                       NSLocalizedString(@"Macroeconomics",@"Macroeconomics"),
                       NSLocalizedString(@"Marginal Analysis",@"Marginal Analysis"),
                       NSLocalizedString(@"Market Economy",@"Market Economy"),
                       NSLocalizedString(@"Minimum Wage",@"Minimum Wage"),
                       NSLocalizedString(@"Monetary Policy",@"Monetary Policy"),
                       NSLocalizedString(@"Net National Product",@"Net National Product"),
                       NSLocalizedString(@"Nominal Value",@"Nominal Value"),
                       NSLocalizedString(@"Normal Good",@"Normal Good"),
                       NSLocalizedString(@"Opportunity Cost",@"Opportunity Cost"),
                       NSLocalizedString(@"Opportunity Set",@"Opportunity Set"),
                       NSLocalizedString(@"Perfect Elasticity",@"Perfect Elasticity"),
                       NSLocalizedString(@"Perfect Inelasticity",@"Perfect Inelasticity"),
                       NSLocalizedString(@"Price Ceiling",@"Price Ceiling"),
                       NSLocalizedString(@"Price Control",@"Price Control"),
                       NSLocalizedString(@"Price Elasticity",@"Price Elasticity"),
                       NSLocalizedString(@"Price Elasticity of Demand",@"Price Elasticity of Demand"),
                       NSLocalizedString(@"Price Elasticity of Supply",@"Price Elasticity of Supply"),
                       NSLocalizedString(@"Price Floor",@"Price Floor"),
                       NSLocalizedString(@"Producer Price Index",@"Producer Price Index"),
                       NSLocalizedString(@"Producer Surplus",@"Producer Surplus"),
                       NSLocalizedString(@"Production Possibilities Frontier",@"Production Possibilities Frontier"),
                       NSLocalizedString(@"Productive Efficiency",@"Productive Efficiency"),
                       NSLocalizedString(@"Quantity Demanded",@"Quantity Demanded"),
                       NSLocalizedString(@"Quantity Supplied",@"Quantity Supplied"),
                       NSLocalizedString(@"Say’s Law",@"Say’s Law"),
                       NSLocalizedString(@"Scarcity",@"Scarcity"),
                       NSLocalizedString(@"Shift in Demand",@"Shift in Demand"),
                       NSLocalizedString(@"Shift in Supply",@"Shift in Supply"),
                       NSLocalizedString(@"Social Surplus",@"Social Surplus"),
                       NSLocalizedString(@"Stagflation",@"Stagflation"),
                       NSLocalizedString(@"Sunk Costs",@"Sunk Costs"),
                       NSLocalizedString(@"Supply",@"Supply"),
                       NSLocalizedString(@"Supply Curve",@"Supply Curve"),
                       NSLocalizedString(@"Supply Schedule",@"Supply Schedule"),
                       NSLocalizedString(@"Surplus",@"Surplus"),
                       NSLocalizedString(@"Tax Incidence",@"Tax Incidence"),
                       NSLocalizedString(@"Total Surplus",@"Total Surplus"),
                       NSLocalizedString(@"Traditional Economy",@"Traditional Economy"),
                       NSLocalizedString(@"Underground Economy",@"Underground Economy"),
                       NSLocalizedString(@"Unitary Elasticity",@"Unitary Elasticity"),
                       NSLocalizedString(@"Usury Laws",@"Usury Laws"),
                       NSLocalizedString(@"Wage Elasticity of Labor Supply",@"Wage Elasticity of Labor Supply"),
                       NSLocalizedString(@"Zero Inelasticity",@"Zero Inelasticity"), nil];
    
    definitionsDetailsList = [NSArray arrayWithObjects:
                              @"",nil];
    
    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/4221049342";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"d35fa22c9e65b89dbf57479aedde16ab" ];
    [self.bannerView loadRequest:[DFPRequest request]];
    self.bannerView.delegate = self;
}

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    
    if (!_searchController.searchBar.superview) {
        self.tableView.tableHeaderView = self.searchController.searchBar;
    }
    if (!self.searchController.active && self.searchController.searchBar.text.length == 0) {
        self.tableView.contentOffset = CGPointMake(0, CGRectGetHeight(self.searchController.searchBar.frame));
    }
    
    if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.MacroEcon.RemoveAds"])
    {
        self.bannerView.hidden = YES;
    }
    else
    {
        self.bannerView.hidden = NO;
    }
}

-(void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
    
    if (self.searchController.isActive) {
        self.searchController.active = NO;
    }
    
    self.bannerView.hidden = YES;
}

- (void)adViewDidReceiveAd:(GADBannerView *)bannerView
{
    self.bannerView.hidden = NO;
}

- (void)adView:(GADBannerView *)adView didFailToReceiveAdWithError:(GADRequestError *)error
{
    NSLog(@"adView:didFailToReceiveAdWithError: %@", error.localizedDescription);
    self.bannerView.hidden = YES;
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    if (self.searchController.isActive && self.searchController.searchBar.text.length > 0) {
        return self.searchResults.count;
    }
    else {
        return [definitionsList count];
    }
    return 0;
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *simpleTableIdentifier = @"KeyTermCell";
    FormulaCell *cell = [tableView dequeueReusableCellWithIdentifier:simpleTableIdentifier];
    if (cell == nil) {
        cell = [[FormulaCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:simpleTableIdentifier];
    }
    
    
    NSString *definitionName = @"";
    if (self.searchController.isActive && (![self.searchController.searchBar.text isEqualToString:@""])) {
        definitionName = [self.searchResults objectAtIndex:indexPath.row];
        cell.nameLabel.text = definitionName;
    }
    else {
        cell.nameLabel.text = [definitionsList objectAtIndex:indexPath.row];
    }
    
    cell.formulaCellView.layer.cornerRadius = 2;
    cell.formulaCellView.layer.masksToBounds = NO;
    cell.formulaCellView.layer.shadowOffset = CGSizeMake(1, 2);
    cell.formulaCellView.layer.shadowColor = [UIColor blackColor].CGColor;
    cell.formulaCellView.layer.shadowOpacity = 0.2;
    cell.formulaCellView.layer.shadowRadius = 5;
    cell.accessoryType = UITableViewCellAccessoryNone;
    if (@available(iOS 13.0, *)) {
        cell.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        
    }
    return cell;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    NSString *detailString = [definitionsList objectAtIndex:indexPath.row];
    NSString *urlString = [detailString stringByReplacingOccurrencesOfString:@" " withString:@"+"];
    NSURL *url = [NSURL URLWithString:[NSString stringWithFormat: @"https://www.google.com/search?source=hp&ei=OnBnW9yzGcqg5wKBkLqgBg&q=%@", urlString]];
    [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:nil];
}

- (BOOL)slideNavigationControllerShouldDisplayLeftMenu
{
    return YES;
}

#pragma mark - Getters / Setters

- (UISearchController *)searchController {
    if (!_searchController) {
        _searchController = [[UISearchController alloc]initWithSearchResultsController:nil];
        _searchController.searchResultsUpdater = self;
        _searchController.obscuresBackgroundDuringPresentation = NO;
        _searchController.searchBar.delegate = self;
        [_searchController.searchBar sizeToFit];
    }
    return _searchController;
}

- (NSArray *)searchResults {
    NSString *searchString = self.searchController.searchBar.text;
    if (searchString.length > 0) {
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"SELF CONTAINS[c] %@", searchString];
        return [definitionsList filteredArrayUsingPredicate:predicate];
    }
    else {
        return definitionsList;
    }
    
    return @[];
}

#pragma mark - UISearchControllerDelegate

- (void)updateSearchResultsForSearchController:(UISearchController *)searchController {
    [self.tableView reloadData];
}

-(IBAction)cancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}

@end
