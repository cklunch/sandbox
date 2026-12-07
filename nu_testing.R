library(devtools)
setwd("/Users/clunch/GitHub/NEON-utilities/neonUtilities")
#setwd("/Users/clunch/GitHub/utilities-test-suite/neonUtilities/")
#install_github('NEONScience/NEON-utilities/neonUtilities', ref='main')

install('.')
Sys.setenv(NEON_API_URL = "https://data.neonscience.org/api/v0/")
Sys.setenv(NEON_API_URL = "https://portal-public-api-cert.internal.portal-nonprod.gcp.neoninternal.org/api/v0/")
Sys.setenv(NEON_API_URL = "https://portal-public-api-int.internal.portal-nonprod.gcp.neoninternal.org/api/v0/")
library(neonUtilities)
load_all()
document()
check()
urlchecker::url_check('.')

setwd("/Users/clunch/GitHub/utilities-test-suite/testUtilities")
test()

library(dplyr)


usera <- paste("neonUtilities/", utils::packageVersion("neonUtilities"), " R/", 
               R.Version()$major, ".", R.Version()$minor, " ", commandArgs()[1], 
               " ", R.Version()$platform, sep="")

req <- httr::GET("https://storage.googleapis.com/neon-publication/NEON.DOM.SITE.DP1.20190.001/CARI/20220601T000000--20220701T000000/basic/NEON.D19.CARI.DP1.20190.001.readme.20231102T154855Z.txt", httr::user_agent("test user agent"))

downloader::download("https://storage.googleapis.com/neon-publication/NEON.DOM.SITE.DP1.20190.001/CARI/20220601T000000--20220701T000000/basic/NEON.D19.CARI.DP1.20190.001.readme.20231102T154855Z.txt",
                     '/Users/clunch/Desktop/testreadme.txt',
                     mode="wb", quiet=T, 
                     headers=c("User-Agent"=usera,
                               "X-API-Token"=""))
# empty string works, NA doesn't

download.file('https://storage.googleapis.com/neon-publication/NEON.DOM.SITE.DP1.20206.001/MCRA/20250601T000000--20250701T000000/expanded/NEON.D16.MCRA.DP1.20206.001.asi_fieldData.2025-06.expanded.20250707T192050Z.csv',
              method='curl',
              destfile='/Users/clunch/Desktop/test.csv')

# DOIs
dois <- getNeonDOI()
dois <- getNeonDOI(dpID='DP1.10003.001')
dois <- getNeonDOI(dpID='DP1.10098.001', release='RELEASE-2022')


# CERT version?
csd <- loadByProduct(dpID='DP4.00130.001', release='LATEST', stack='cert',
                     startdate='2021-04', enddate='2021-09',
                     site=c('BLDE','OKSR','REDB'),
                     token=Sys.getenv('CERT_LATEST'), check.size=F)

# PARQL from pachy
ql <- loadByProduct(dpID='DP1.00066.001', release='LATEST', stack='cert',
                     startdate='2022-04', enddate='2022-09',
                     site=c('HEAL','MOAB','GUAN'),
                     token=Sys.getenv('CERT_LATEST'), check.size=F)

gg <- ggplot(ql$PARQL_30min, aes(endDateTime, linePARMean, color=horizontalPosition)) +
  geom_line() +
  facet_wrap(~siteID)
gg

gg <- ggplot(dum$TSD_30_min, aes(endDateTime, tsdWaterTempMean, color=verticalPosition)) +
  geom_line() +
  facet_wrap(~siteID)
gg

ql <- loadByProduct(dpID='DP1.00066.001', include.provisional=T, stack='cert',
                    startdate='2023-07', enddate='2023-09',
                    site=c('HEAL','MOAB','GUAN'),
                    token=Sys.getenv('CERT_LATEST'), check.size=F)

ql <- loadByProduct(dpID='DP1.00066.001', stack='cert',
                    startdate='2022-04', enddate='2022-09',
                    site=c('HEAL','MOAB','GUAN'),
                    token=Sys.getenv('CERT_LATEST'), check.size=F)



# LATEST accessible?
fsp <- loadByProduct(dpID='DP1.30012.001', package='basic', release='LATEST', 
                     check.size=F)

brd <- loadByProduct(dpID='DP1.10003.001', release='LATEST',
                     startdate='2019-01', enddate='2020-12',
                     site=c('HARV','LAJA','RMNP','TEAK','SJER','WREF'),
                     token=Sys.getenv('LATEST_TOKEN'), check.size=F)

pr <- loadByProduct(dpID='DP1.00024.001', release='LATEST',
                     startdate='2022-09', enddate='2022-10',
                     site=c('ABBY','BIGC'),
                     token=Sys.getenv('LATEST_TOKEN'), check.size=F)

swss <- loadByProduct(dpID='DP1.00094.001', release='LATEST',
                    startdate='2022-07', enddate='2022-08',
                    site=c('DSNY','CPER'),
                    token=Sys.getenv('LATEST_TOKEN'), check.size=F)


# science review flags
ql <- loadByProduct(dpID='DP1.00066.001', release='LATEST',
                    startdate='2022-09', enddate='2022-10',
                    site=c('SERC','WREF'),
                    token=Sys.getenv('LATEST_TOKEN'), check.size=F)

pcp <- loadByProduct(dpID='DP1.00006.001', release='LATEST',
                    startdate='2022-07', enddate='2022-10',
                    site=c('DSNY','HARV'),
                    token=Sys.getenv('LATEST_TOKEN'), check.size=F)

rad <- loadByProduct(dpID='DP1.00023.001', release='LATEST',
                    startdate='2022-05', enddate='2022-10',
                    site=c('BLDE','WREF'),
                    token=Sys.getenv('LATEST_TOKEN'), check.size=F)

st <- loadByProduct(dpID='DP1.20053.001', release='LATEST',
                     startdate='2022-01', enddate='2022-02',
                     site=c('BLDE','ARIK'),
                     token=Sys.getenv('LATEST_TOKEN'), check.size=F)

eos <- loadByProduct(dpID='DP1.20016.001', release='LATEST',
                    startdate='2022-01', enddate='2022-01',
                    site=c('BIGC','WLOU'),
                    token=Sys.getenv('LATEST_TOKEN'), check.size=F)

# SRFs
pr <- loadByProduct(dpID='DP1.00024.001', site=c('ABBY','SRER'),
                   startdate='2022-03', enddate='2022-04',
                   timeIndex=30, check.size=F)

pr <- loadByProduct(dpID='DP1.00024.001', site=c('ABBY','SRER'),
                    startdate='2024-06', enddate='2024-07',
                    ver=c('010','020'),
                    timeIndex=30, check.size=F)

Sys.time()
pr <- loadByProduct(dpID='DP1.00024.001', site='BARR',
                    timeIndex=30, check.size=F, include.provisional=T,
                    token=Sys.getenv('NEON_TOKEN'), package='expanded')
Sys.time()

zipsByProduct(dpID='DP1.00024.001', site='BARR',
              timeIndex=30, check.size=F, include.provisional=T,
              token=Sys.getenv('NEON_TOKEN'), package='expanded',
              savepath='/Users/clunch/Desktop')
Sys.time()
pr <- stackByTable('/Users/clunch/Desktop/filesToStack00024/', savepath='envt')
Sys.time()

# HOR/VER
getHorVer('DP1.20033.001', site='ARIK')
getHorVer('DP1.00001.001', site='HARV')
getHorVer('DP1.20267.001', site='POSE')
getHorVer('DP1.20100.001', site='POSE')

# other LATEST
mos <- loadByProduct(dpID='DP1.10043.001', release='LATEST',
                    startdate='2019-01', enddate='2021-12',
                    token=Sys.getenv('LATEST_TOKEN'), check.size=F)

asc_LATEST <- neonUtilities::loadByProduct(
  dpID='DP1.20194.001',
  check.size=F,
  startdate = "2018-01",
  enddate = "2020-12",
  site = "all",
  package='expanded',
  release = "LATEST",
  token = token)

downloader::download("https://data.neonscience.org/api/v0/data/package/DP1.30012.001/GRSM/2015-08?package=basic&release=LATEST", 
                     destfile='/Users/clunch/Desktop/test.zip',
                     mode="wb", quiet=T, 
                     headers = c('X-API-Token'= Sys.getenv('LATEST_TOKEN')))

dpID <- 'DP1.30012.001'
package <- 'basic'
release <- 'LATEST'
token <- Sys.getenv('LATEST_TOKEN')
site <- 'all'
startdate <- NA
enddate <- NA
timeIndex <- 'all'
tabl <- 'all'



byFileAOP(dpID='DP3.30019.001', site='TREE', year=2017, savepath='/Users/clunch/Desktop')
byFileAOP(dpID='DP3.30019.001', site='TREE', year=2017, 
          savepath='/Users/clunch/Desktop', 
          include.provisional=T,
          token=Sys.getenv('NEON_TOKEN'))
byFileAOP(dpID='DP3.30019.001', site='MCDI', year=2020, savepath='/Users/clunch/Desktop')

dpID <- 'DP3.30019.001'
site <- 'TREE'
year <- 2017
savepath <- '/Users/clunch/Desktop'
include.provisional <- T
token <- Sys.getenv('NEON_TOKEN')

byTileAOP(dpID = "DP3.30006.001", site = "WREF", year = "2017", 
          easting = c(571000,578000), 
          northing = c(5079000,5080000), 
          savepath='/Users/clunch/Desktop')
byTileAOP(dpID = "DP3.30015.001", site = "WREF", year = 2022, 
          easting = c(571000,578000), 
          northing = c(5079000,5080000), 
          savepath='/Users/clunch/Desktop',
          token=Sys.getenv('NEON_TOKEN'))
byTileAOP(dpID = "DP3.30015.001", site = "WREF", year = 2022, 
          easting = c(571000,578000), 
          northing = c(5079000,5080000), 
          include.provisional = T,
          savepath='/Users/clunch/Desktop')

byFileAOP(dpID='DP1.30006.001', site='TREE', year=2017, 
          savepath='/Users/clunch/Desktop', 
          include.provisional=T,
          token=Sys.getenv('NEON_TOKEN'))



zipsByProduct(dpID='DP1.20190.001', site='OKSR', 
              startdate='2019-01', enddate='2020-12',
              package='expanded', savepath='/Users/clunch/Desktop',
              check.size=F)
# manually added data frame files
r <- stackByTable('/Users/clunch/Desktop/filesToStack20190/', savepath='envt')

rea <- loadByProduct(dpID='DP1.20190.001', site='SYCA', 
              startdate='2021-01', enddate='2021-12',
              package='expanded', check.size=F,
              release='LATEST', token=Sys.getenv('LATEST_TOKEN'))


deflag <- stackEddy('/Users/clunch/Desktop/deflagging/', level='dp01', var='isoCo2', avg=30)

df <- loadByProduct(dpID = 'DP1.20206.001', site = 'ARIK', 
                    startdate = '2021-05', enddate = '2021-05', 
                    check.size = FALSE, package='expanded', 
                    token = Sys.getenv('NEON_TOKEN'))

a<-data.frame(x=1:10,y=1:10)
test<-function(z){
  nm <-deparse(substitute(z))
  print(nm)
  }

# files with release tags
stackByTable('/Users/clunch/Desktop/NEON_temp-soil.zip') # working
st <- stackByTable('/Users/clunch/Desktop/NEON_temp-soil.zip', savepath='envt') # working!
csd <- stackByTable('/Users/clunch/Desktop/NEON_discharge-stream-l4.zip', savepath='envt') # working
cfc <- stackByTable('/Users/clunch/Desktop/NEON_chem-phys-foliar.zip', savepath='envt') # working
stackByTable('/Users/clunch/Desktop/NEON_chem-phys-foliar.zip') # working
stackByTable('/Users/clunch/Desktop/NEON_discharge-stream-l4.zip') # working
stackByTable('/Users/clunch/Desktop/filesToStack00002/')
gch <- stackByTable('/Users/clunch/Desktop/NEON_chem-groundwater.zip', savepath='envt')
stackByTable('/Users/clunch/Desktop/NEON_count-beetles.zip')
bt <- stackByTable('/Users/clunch/Desktop/NEON_temp-bio.zip', savepath='envt')
stackByTable('/Users/clunch/Desktop/NEON_traits-foliar.zip')
stackByTable('/Users/clunch/Desktop/NEON_par.zip')
p <- stackByTable('/Users/clunch/Desktop/NEON_par.zip', savepath='envt')
stackByTable('/Users/clunch/Desktop/NEON_clip-plant-aqu.zip')
aq <- stackByTable('/Users/clunch/Desktop/NEON_clip-plant-aqu.zip', savepath='envt')


# download by release
brd <- loadByProduct(dpID='DP1.10003.001', check.size=F, package='expanded',
                     release='PROVISIONAL', include.provisional=T,
                     token=Sys.getenv('NEON_TOKEN'))

inv <- loadByProduct(dpID='DP1.20120.001', package='expanded', 
                     release='RELEASE-2025', site=c('COMO','OKSR','MCRA','SYCA','PRLA','REDB'),
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

invrate <- loadByProduct(dpID='DP1.20120.001', package='expanded', 
                     release='RELEASE-2025', site='all',
                     check.size=F, token=Sys.getenv('PUBLIC_TOKEN'))

inv <- loadByProduct(dpID='DP1.20126.001', package='expanded', 
                     release='RELEASE-2025', site=c('OKSR','MCRA','PRLA','REDB'),
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))


# no data in release for parameters:
brd.no <- loadByProduct(dpID='DP1.10003.001', check.size=F, 
                     release='RELEASE-2021', startdate='2020-01',
                     token=Sys.getenv('NEON_TOKEN'))


zipsByProduct(dpID='DP1.10003.001', check.size=F, 
              site=c('PUUM','NIWO'),
              startdate='2018-01', enddate='2022-12', 
              savepath='/Users/clunch/Desktop',
              token=Sys.getenv('NEON_TOKEN'))
stackByTable('/Users/clunch/Desktop/filesToStack10003')

zipsByProduct(dpID='DP1.10033.001', check.size=F, 
              site=c('HARV','SJER'), package='expanded',
              startdate='2018-01', enddate='2022-12', 
              savepath='/Users/clunch/Desktop',
              token=Sys.getenv('NEON_TOKEN'))
stackByTable('/Users/clunch/Desktop/filesToStack10033')

# zips test
zipsByProduct(dpID='DP1.00005.001', check.size=F, 
              timeIndex=30,
              site=c('PUUM','NIWO'), package='expanded',
              startdate='2022-06', enddate='2024-06', 
              savepath='/Users/clunch/Desktop',
              token=Sys.getenv('PUBLIC_TOKEN'))
stackByTable('/Users/clunch/Desktop/filesToStack00005')

# science review flag test - one unresolved
biotemp <- loadByProduct(dpID='DP1.00005.001', check.size=F, 
              timeIndex=30,
              site=c('PUUM','NIWO'), package='expanded',
              startdate='2022-06', enddate='2024-06', 
              token=Sys.getenv('PUBLIC_TOKEN'))


# time test
wind <- stackByTable('/Users/clunch/Desktop/NEON_wind-2d.zip', savepath='envt')

# download single table
zipsByProduct(dpID='DP1.10026.001', tabl='cfc_carbonNitrogen',
              savepath='/Users/clunch/Desktop',
              check.size=F, token=Sys.getenv('NEON_TOKEN'))
cfc.n <- stackByTable('/Users/clunch/Desktop/filesToStack10026', savepath='envt')

cfcc <- loadByProduct(dpID='DP1.10026.001', tabl='cfc_chlorophyll',
                      include.provisional=T, site=c('HARV','BLAN','NIWO','CPER','CLBJ','JORN'),
                      check.size=F, token=Sys.getenv('NEON_TOKEN'))

ltr_CN <- loadByProduct(dpID = "DP1.10033.001", 
                        tabl = 'ltr_litterCarbonNitrogen', 
                        release='RELEASE-2021',
                        check.size=F, token=Sys.getenv('NEON_TOKEN'))

sls_collect <- loadByProduct(dpID = "DP1.10086.001", tabl = 'sls_soilCoreCollection', 
                              check.size=F, token=Sys.getenv('NEON_TOKEN'))

veg <- loadByProduct(dpID='DP1.10098.001', tabl='vst_mappingandtagging',
                     site=c('WREF','SJER'),
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

vn <- loadByProduct(dpID='DP1.10098.001', tabl='vst_non-woody',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))
vnl <- loadByProduct(dpID='DP1.10098.001', tabl='vst_non-woody',
                     release='LATEST', check.size=F, token=Sys.getenv('LATEST_TOKEN'))
nst <- loadByProduct(dpID='DP1.10045.001', tabl='vst_perplotperyear',
                     release='RELEASE-2021', check.size=F, token=Sys.getenv('LATEST_TOKEN'))
nst <- loadByProduct(dpID='DP1.10045.001', tabl='nst_perindividual',
                     release='current', check.size=F, token=Sys.getenv('LATEST_TOKEN'))

# lab table error
brdp <- loadByProduct(dpID='DP1.10003.001', tabl='brd_personnel',
                      package='expanded', site=c('HARV','BLAN','MLBS','LAJA'),
                      check.size=F, token=Sys.getenv('NEON_TOKEN'))

brdp <- loadByProduct(dpID='DP1.10003.001', tabl='brd_personnel', 
                      release='PROVISIONAL', include.provisional=T,
                      package='expanded', site=c('HARV','BLAN','MLBS','LAJA'),
                      check.size=F, token=Sys.getenv('NEON_TOKEN'))

ntrp <- loadByProduct(dpID='DP1.10086.001', tabl='ntr_externalSummary',
                      package='expanded', site=c('HARV','BLAN','MLBS','LAJA'),
                      check.size=F, token=Sys.getenv('NEON_TOKEN'))

# table in wrong product error
veg <- loadByProduct(dpID='DP1.10098.001', tabl='bgc_CNiso_externalSummary',
                     site=c('WREF','SJER'),
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

# bad table name
veg <- loadByProduct(dpID='DP1.10098.001', tabl='garbage', site=c('WREF','SJER'),
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

dpID <- 'DP1.20093.001'
site <- c('ARIK','POSE','KING')
package <- "expanded"
startdate <- NA
enddate <- NA
tabl <- 'swc_domainLabData'
token <- Sys.getenv('NEON_TOKEN')

dpID <- 'DP1.10003.001'
site <- c('HARV','BLAN','MLBS','LAJA')
package <- "expanded"
startdate <- NA
enddate <- NA
tabl <- 'brd_personnel'
token <- Sys.getenv('NEON_TOKEN')

# time test
Sys.time()
swc <- loadByProduct(dpID='DP1.00094.001', site='RMNP', startdate='2017-05',
                     enddate='2017-08', check.size=F, token=Sys.getenv('NEON_TOKEN'),
                     nCores=5)
Sys.time()

# memory test
zipsByProduct(dpID='DP1.00094.001', site='RMNP', 
              savepath='/Users/clunch/Desktop',
              check.size=F, token=Sys.getenv('NEON_TOKEN'))
stackByTable('/Users/clunch/Desktop/filesToStack00094/')
stackByTable('/Users/clunch/Desktop/filesToStack00094/', nCores=4, saveUnzippedFiles = T)
# with 2.0, crashes at 72% of 1 min table
# 1.3.8 crashes at 79% of table. hahahaha
# 2.0 with 4 cores: crashes at 79% - wasn't actually parallelizing
# with parallelization, crashes at 87%

# testing stack set of files
stackByTable(list.files('/Users/clunch/Desktop/filesToStack10053/', full.names = T), saveUnzippedFiles = T)
stackByTable(list.dirs('/Users/clunch/Desktop/filesToStack10053/', full.names = T), saveUnzippedFiles = T)
cfi <- stackByTable(list.dirs('/Users/clunch/Desktop/filesToStack10053/', full.names = T), 
                    saveUnzippedFiles = T, savepath='envt')
# should fail, file paths incomplete
stackByTable(list.files('/Users/clunch/Desktop/filesToStack10053/'), saveUnzippedFiles = T)


# testing stackEddy() on set of files
dum <- stackEddy(c('/Users/clunch/Desktop/filesToStack00200/NEON.D01.HARV.DP4.00200.001.nsae.2018-06.basic.h5',
                   '/Users/clunch/Desktop/filesToStack00200/NEON.D01.HARV.DP4.00200.001.nsae.2018-07.basic.h5',
                   '/Users/clunch/Desktop/filesToStack00200/NEON.D13.NIWO.DP4.00200.001.nsae.2018-06.basic.h5',
                   '/Users/clunch/Desktop/filesToStack00200/NEON.D13.NIWO.DP4.00200.001.nsae.2018-07.basic.h5'))

dum2 <- stackEddy(c('/Users/clunch/Desktop/filesToStack00200/NEON.D01.HARV.DP4.00200.001.2018-06.basic.20190521T201956Z.zip',
                    '/Users/clunch/Desktop/filesToStack00200/NEON.D01.HARV.DP4.00200.001.2018-07.basic.20190521T201600Z.zip'))

clbj <- stackEddy(c('/Users/clunch/Desktop/NEON.D11.CLBJ.DP4.00200.001.nsae.2021-08-18.expanded.20220511T190125Z.h5.gz',
                    '/Users/clunch/Desktop/NEON.D11.CLBJ.DP4.00200.001.nsae.2021-08-19.expanded.20220511T190309Z.h5.gz'))

clbj <- stackEddy(c('/Users/clunch/Desktop/NEON.D11.CLBJ.DP4.00200.001.nsae.2021-08-18.expanded.20220511T190125Z.h5',
                    '/Users/clunch/Desktop/NEON.D11.CLBJ.DP4.00200.001.nsae.2021-08-19.expanded.20220511T190309Z.h5'))

foot <- footRaster(c('/Users/clunch/Desktop/NEON.D11.CLBJ.DP4.00200.001.nsae.2021-08-18.expanded.20220511T190125Z.h5',
                     '/Users/clunch/Desktop/NEON.D11.CLBJ.DP4.00200.001.nsae.2021-08-19.expanded.20220511T190309Z.h5'))

# methane
meth <- stackEddy('/Users/clunch/Desktop/filesToStack00200', level='dp01',
                  var='ch4Conc', avg=30)



# Steph incomplete data problem
apl_allTabs <- loadByProduct(dpID = "DP1.20066.001",
                             site = "TOOK",
                             package = "expanded",
                             startdate = "2019-07",
                             enddate = "2019-07",
                             check.size = FALSE)



# testing stackFromStore()
library(neonstore)

neon_download(product="DP1.10026.001", 
              type="expanded",
              site=c("TOOL","WREF","GUAN"))

Sys.setenv(NEONSTORE_HOME = '/Users/clunch/data/neonstore')
neon_download(product="DP1.10026.001",
              type="expanded",
              site=c("BONA","CLBJ","DCFS","DELA","GRSM","KONZ","LENO","MOAB","NOGP","SOAP","UKFS"))
cfcStore <- stackFromStore('/Users/clunch/data/neonstore', dpID='DP1.10026.001', 
                           site=c('DELA','SOAP','NOGP'), pubdate='2025-07-10',
                           package='expanded', zipped=F, load=T)

temp <- stackFromStore(filepaths='/Users/clunch/data/neonstore',
                       dpID="DP1.00002.001", 
                       startdate="2019-03",
                       enddate="2019-04",
                       package="basic",
                       site=c("TOOL","WREF"))

cfc <- stackFromStore(filepaths='/Users/clunch/data/neonstore',
                      dpID='DP1.10026.001',
                      package='expanded')

cfc <- stackFromStore(filepaths='/Users/clunch/data/neonstore',
                      dpID='DP1.10026.001',
                      package='expanded',
                      site=c('TOOL','WREF'))


cfc <- stackFromStore('/Users/clunch/Dropbox/data/neonstore', dpID='DP1.10026.001', 
               site=c('CLBJ','NOGP'), package='expanded', zipped=T, load=T)
cfc <- stackFromStore('/Users/clunch/Dropbox/data/neonstore', dpID='DP1.10026.001', 
                      site=c('KONZ','DELA','LENO','SOAP','BONA'), pubdate='2020-10-09',
                      package='expanded', zipped=F, load=T)
cfc <- stackFromStore('/Users/clunch/Dropbox/data/neonstore', dpID='DP1.10026.001', 
                      site=c('UNDE','KONA','JERC'), zipped=F, load=T, timeIndex=60)
cfc <- stackByTable(c('/Users/clunch/Dropbox/data/neonstore/NEON.D02.SERC.DP1.10026.001.2016-07.expanded.20200323T154228Z.zip',
                      '/Users/clunch/Dropbox/data/neonstore/NEON.D05.STEI.DP1.10026.001.2017-08.expanded.20200504T151826Z.zip'),
                    saveUnzippedFiles = T)
dst <- stackFromStore('/Users/clunch/Dropbox/data/neonstore', dpID='DP1.00017.001',
                      package='expanded', zipped=T, load=T) # not working
dst <- stackFromStore('/Users/clunch/Dropbox/data/neonstore', dpID='DP1.00017.001',
                      package='expanded', zipped=F, load=T)

neon_download(product="DP1.00017.001", 
              type="expanded",
              site=c("RMNP","ONAQ"))
dst <- stackFromStore('/Users/clunch/data/neonstore', dpID='DP1.00017.001',
                      package='expanded', timeIndex=60, zipped=F, load=T)

mam <- stackFromStore(neon_dir(), dpID='DP1.10072.001', package='expanded')

neon_download(product='DP1.10003.001', type='expanded', dir=neon_dir())
brd <- stackFromStore(neon_dir(), dpID='DP1.10003.001', package='expanded')
# confirm same
bird <- loadByProduct(dpID='DP1.10003.001', package='expanded')

flux <- stackFromStore('/Users/clunch/GitHub/utilities-test-suite/testUtilities/inst/extdata/neonstore/', 
                       dpID='DP4.00200.001', 
                       site='TOOL',
                       package='basic', zipped=F, load=T, level='dp04')

iso <- stackFromStore('/Users/clunch/GitHub/utilities-test-suite/testUtilities/inst/extdata/neonstore/', dpID='DP4.00200.001', 
                       package='basic', zipped=F, load=T, level='dp01', timeIndex=30,
                       var='dlta13CCo2')


filepaths <- '/Users/clunch/Dropbox/data/neonstore'
dpID <- 'DP1.10026.001'
site <- c('KONZ','DELA','LENO','SOAP','BONA')
zipped <- F
load <- T
pubdate <- "2020-10-07"
package <- "expanded"
startdate <- NA
enddate <- NA

# new download structure for SAE
flux <- stackEddy('/Users/clunch/Desktop/NEON_eddy-flux.zip', level='dp04')
flux <- stackEddy('/Users/clunch/Desktop/PROD_eddy-flux.zip', level='dp04')
flux <- stackEddy('/Users/clunch/Desktop/NEON_eddy-flux', level='dp04')

flux <- stackEddy('/Users/clunch/Desktop/NEON.D18.TOOL.DP4.00200.001.nsae.2018-07-19.expanded.h5', 
                  level='dp04')
iso <- stackEddy('/Users/clunch/Desktop/NEON.D18.TOOL.DP4.00200.001.nsae.2018-07-19.expanded.h5',
                 level="dp01", avg=30, var=c("dlta13CCo2","dlta18OH2o"))

del <- stackEddy('/Users/clunch/Desktop/filesToStack00200PUUMAprMay/', 
                 var = 'dlta18OH2oRefe', avg = 9, level = 'dp01')

wnd <- stackEddy(list.files('/Users/clunch/Desktop/filesToStack00200/', pattern='.h5$',
                            full.names=T), 
                 var = 'soni', avg = 30, level = 'dp01')

filepath <- '/Users/clunch/Desktop/NEON_eddy-flux.zip'
level <- 'dp04'
var <- NA
avg <- NA

# .gz files for SAE
zipsByProduct("DP4.00200.001", site = "PUUM",
              startdate = "2021-06",
              enddate = "2021-08",
              release='LATEST',
              savepath = "/Users/clunch/Desktop",
              check.size = FALSE, 
              token=Sys.getenv('LATEST_TOKEN'))

zipsByProduct("DP4.00200.001", site = c("MOAB","NIWO"),
              startdate = "2024-07",
              enddate = "2024-09",
              release = "current",
              savepath = "/Users/clunch/Desktop",
              check.size = FALSE, 
              package='expanded',
              include.provisional=TRUE,
              token=Sys.getenv('LATEST_TOKEN'))

zipsByProduct("DP4.00200.001", site = c("CPER"),
              startdate = "2023-11",
              enddate = "2023-12",
              release = "current",
              savepath = "/Users/clunch/Desktop",
              check.size = FALSE, 
              package='expanded',
              include.provisional=TRUE,
              token=Sys.getenv('LATEST_TOKEN'))

zipsByProduct("DP4.00200.001", site = c("PUUM","WREF"),
              startdate = "2024-06",
              enddate = "2024-08",
              release='current',
              savepath = "/Users/clunch/Desktop",
              check.size = FALSE, 
              token=Sys.getenv('LATEST_TOKEN'))

flux <- stackEddy('/Users/clunch/Desktop/filesToStack00200/', level='dp04')
flux <- stackEddy('/Users/clunch/Desktop/filesToStack00200WREFPUUM/', level='dp04')
flux <- stackEddy('/Users/clunch/Desktop/PUUM_flux_files/', level='dp04')
flux <- stackEddy(filepath = list.files('/Users/clunch/Desktop/filesToStack00200/', 
                                        pattern='[.]h5', full.names = T))
dp1 <- stackEddy('/Users/clunch/Desktop/filesToStack00200/', 
                 level='dp01', avg=2, var='co2Stor')
dp1$HARV$hour <- paste(lubridate::date(dp1$HARV$timeBgn), lubridate::hour(dp1$HARV$timeBgn), sep=".")

Sys.time()
dp1 <- stackEddy('/Users/clunch/Desktop/filesToStack00200/', level='dp01', avg=30)
Sys.time()
# v2.2.3.9000: 11.5 minutes
# with pre-ordering tables: 11 minutes
# using merge.data.table: 5.4 minutes
# moving eddyStampCheck() before stacking: still 5.4 minutes
# join first, then stack: 4.1 minutes

Sys.time()
dp1 <- stackEddy('/Users/clunch/Desktop/filesToStack00200/', level='dp01', avg=30, useFasttime=T)
Sys.time()

# with fasttime: 1.9 minutes

chg <- stackEddy('/Users/clunch/Desktop/filesToStack00200/', level='dp03', avg=30, useFasttime=T)
dp2 <- stackEddy('/Users/clunch/Desktop/filesToStack00200/', level='dp02', avg=30, useFasttime=T)

Sys.time()
isoTest <- stackEddy(filepath = '/Users/clunch/Desktop/filesToStack00200/', 
                     level = "dp01", 
                     var = c("dlta13CCo2","dlta18OH2o"), 
                     avg = "06", metadata=T)
Sys.time()
# 2.3.0.9200: 14 seconds
# v2.2.1: 14 seconds

# comparing to Python
isoTestP <- stackEddy(filepath = '/Users/clunch/Desktop/filesToStack00200/', 
                     level = "dp01", 
                     var = c("dlta13CCo2","dlta18OH2o"), 
                     avg = "06", metadata=T)

isoTestP9 <- stackEddy(filepath = '/Users/clunch/Desktop/filesToStack00200/', 
                      level = "dp01", 
                      var = c("dlta13CCo2","dlta18OH2o"), 
                      avg = 9, metadata=F)

flux <- stackEddy('/Users/clunch/Desktop/filesToStack00200/')

isoTpy <- read.csv('/Users/clunch/Desktop/iso6min.csv')
isoTpy$timeBgn <- as.POSIXct(isoTpy$timeBgn, tz='GMT', format='%Y-%m-%d %H:%M:%S')
isoTpy$timeEnd <- as.POSIXct(isoTpy$timeEnd, tz='GMT', format='%Y-%m-%d %H:%M:%S')

plot(isoTestP$TOOL$data.isoCo2.dlta13CCo2.mean~isoTestP$TOOL$timeEnd, type='l')
lines(isoTpy$data.isoCo2.dlta13CCo2.mean~isoTpy$timeEnd, col='blue')

iso9py <- read.csv('/Users/clunch/Desktop/iso9min.csv')
iso9py$timeBgn <- as.POSIXct(iso9py$timeBgn, tz='GMT', format='%Y-%m-%d %H:%M:%S')
iso9py$timeEnd <- as.POSIXct(iso9py$timeEnd, tz='GMT', format='%Y-%m-%d %H:%M:%S')

plot(isoTestP9$TOOL$data.isoH2o.dlta18OH2o.mean~isoTestP9$TOOL$timeEnd, type='l')
lines(iso9py$data.isoH2o.dlta18OH2o.mean~iso9py$timeEnd, col='blue')

fluxpy <- read.csv('/Users/clunch/Desktop/fluxJORN.csv')
fluxpy$timeBgn <- as.POSIXct(fluxpy$timeBgn, tz='GMT', format='%Y-%m-%d %H:%M:%S')
fluxpy$timeEnd <- as.POSIXct(fluxpy$timeEnd, tz='GMT', format='%Y-%m-%d %H:%M:%S')

plot(flux$JORN$data.fluxCo2.turb.flux~flux$JORN$timeEnd, type='l')
lines(fluxpy$data.fluxCo2.turb.flux~fluxpy$timeEnd, col='blue')

plot(flux$JORN$data.fluxCo2.turb.flux~flux$JORN$timeEnd, type='l', ylim=c(-20,20))
lines(fluxpy$data.fluxCo2.turb.flux~fluxpy$timeEnd, col='blue')





Sys.time()
flux <- stackEddy('/Users/clunch/Desktop/expanded00200/', 
                  level='dp04', metadata=T, useFasttime=T)
Sys.time()
iso <- stackEddy('/Users/clunch/Desktop/expanded00200/',
                 level="dp01", avg=30, var=c("dlta13CCo2","dlta18OH2o"), 
                 metadata=T, useFasttime=T)
Sys.time()

fx <- stackEddy('/Users/clunch/Desktop/NEON_eddy-flux.zip', level='dp04')
fx <- stackEddy('/Users/clunch/Desktop/NEON_eddy-flux/', level='dp04')

# fancy figures for ambassadors
g <- ggplot(subset(dp1$HARV, !verticalPosition %in% c("co2Zero","co2Med","co2Low","co2High") & 
                     timeBgn < as.POSIXct("2021-06-03", format="%Y-%m-%d")),
            aes(y=verticalPosition)) + 
  geom_path(aes(x=data.co2Stor.rtioMoleDryCo2.mean,
                group=hour, col=hour)) + 
  theme(legend.position="none") + 
  xlab("CO2") + ylab("Tower level")
g

g <- ggplot(subset(flux$HARV, flux$HARV$timeBgn < as.POSIXct("2021-06-05", format="%Y-%m-%d")),
            aes(y=data.fluxCo2.nsae.flux, x=timeBgn)) +
  geom_point(size=0.7) +
  ylim(-35,20)
g

lhflux <- stackEddy("/Users/clunch/Desktop/filesToStack00200", avg = 30, runLocal = F)
lhflux <- stackEddy("/Users/clunch/Desktop/filesToStack00200", avg = 30, runLocal = T)
lhflux <- stackEddy("/Users/clunch/Desktop/filesToStack00200", avg = 30)
lhflux2 <- stackEddy("/Users/clunch/Desktop/filesToStack00200_half_unzipped/", avg = 30)

alldp01 <- stackEddy("/Users/clunch/Desktop/filesToStack00200", level='dp01', avg = 9)


zipsByProduct(site = "SJER", 
              dpID = "DP4.00200.001", 
              startdate = "2019-06", 
              enddate = "2019-07", 
              package = "basic", 
              check.size = F, 
              savepath = '/Users/clunch/Desktop')

isoTest <- stackEddy(filepath = '/Users/clunch/Desktop/filesToStack00200/', 
                     level = "dp01", 
                     var = c("dlta13CCo2","dlta18OH2o"), 
                     avg = "09")

storTest <- stackEddy(filepath = '/Users/clunch/Desktop/filesToStack00200/', 
                     level = "dp01", 
                     var = c("rtioMoleDryCo2","rtioMoleDryH2o"), 
                     avg = "02")

tempTest <- stackEddy(filepath = '/Users/clunch/Desktop/NEON.D16.ABBY.DP4.00200.001.nsae.2022-08.basic.20230223T233702Z.h5', 
                      level = "dp01", 
                      var = c("co2Stor","temp"), 
                      avg = "30")

zipsByProduct(site = "WREF", 
              dpID = "DP4.00200.001", 
              startdate = "2019-06", 
              enddate = "2019-07", 
              package = "basic", 
              check.size = F, 
              savepath = '/Users/clunch/Desktop')

isoTestW <- stackEddy(filepath = '/Users/clunch/Desktop/filesToStack00200/', 
                     level = "dp01", 
                     var = c("dlta13CCo2","dlta18OH2o"), 
                     avg = "09")


# expanded
zipsByProduct(site = "MOAB", 
              dpID = "DP4.00200.001", 
              startdate = "2021-06", 
              enddate = "2021-06", 
              package = "expanded", 
              check.size = F, 
              release = 'RELEASE-2023',
              savepath = '/Users/clunch/Desktop')

flux <- stackEddy('/Users/clunch/Desktop/NEON.D03.OSBS.DP4.00200.001.2019-03.expanded.20210118T143742Z/', 
                  level='dp04')
foot <- footRaster('/Users/clunch/Desktop/filesToStack00200/NEON.D13.MOAB.DP4.00200.001.nsae.2023-10-15.expanded.20231024T164932Z.h5')
foot <- footRaster('/Users/clunch/Desktop/filesToStack00200/NEON.D13.MOAB.DP4.00200.001.2021-06.expanded.20230127T120753Z.RELEASE-2023/NEON.D13.MOAB.DP4.00200.001.nsae.2021-06-03.expanded.20221208T043139Z.h5')
foot <- footRaster('/Users/clunch/Desktop/NEON.D16.ABBY.DP4.00200.001.nsae.2022-05-25.expanded.20221206T174118Z.h5')
terra::contour(foot$MOAB.summary, col=topo.colors(24), 
                      levels=0.001*0:24, filled=TRUE)
terra::contour(foot$MOAB.summary, col=topo.colors(24), 
               levels=0.001*0:24, filled=TRUE,
               xlim=c(640500,641500),
               ylim=c(4234000,4235000))

foot <- footRaster('/Users/clunch/Desktop/filesToStack00200/NEON.D13.MOAB.DP4.00200.001.nsae.2024-07-31.expanded.20260114T014436Z.h5')
terra::contour(foot$MOAB.summary, col=topo.colors(24), 
               levels=0.001*0:24, filled=TRUE)
terra::contour(foot$MOAB.summary, col=topo.colors(24), 
               levels=0.001*0:24, filled=TRUE,
               xlim=c(640500,641500),
               ylim=c(4234000,4235000))


# testing for stackEddy() duplication
dp1 <- stackEddy('/Users/clunch/Desktop/filesToStack00200/', level='dp01', avg=30)
which(duplicated(dp1$MOAB[,c('horizontalPosition','verticalPosition','timeBgn')]))

dp1.1 <- stackEddy(c('/Users/clunch/Desktop/filesToStack00200/NEON.D20.PUUM.DP4.00200.001.nsae.2022-06.basic.20221215T172444Z.h5',
                     '/Users/clunch/Desktop/filesToStack00200/NEON.D20.PUUM.DP4.00200.001.nsae.2022-07.basic.20220808T195138Z.h5'), 
                   level='dp01', avg=1, useFasttime=T)
which(duplicated(dp1.1$PUUM[,c('horizontalPosition','verticalPosition','timeBgn')]))
dp.dup <- dp1.1$PUUM[which(duplicated(dp1.1$PUUM[,c('horizontalPosition','verticalPosition','timeBgn')])),]

isoTest <- stackEddy(filepath = '/Users/clunch/Desktop/filesToStack00200/', 
                     level = "dp01", 
                     var = c("dlta13CCo2","dlta18OH2o"), 
                     avg = "09", useFasttime=T)
isoTest <- stackEddy(filepath = '/Users/clunch/Desktop/NEON_eddy-flux/', 
                     level = "dp01", 
                     var = c("dlta13CCo2","dlta18OH2o"), 
                     avg = 9, useFasttime=T)
which(duplicated(isoTest$SJER[,c('horizontalPosition','verticalPosition','timeBgn')]))
# BAD!
# same in v2.2.1
# this is happening because 13C data have been moved to a 6-min sampling interval, but 
# tables are still named 9min. Tables will be renamed in RELEASE-2024
# for 2022-05 to -07 PUUM, the timeBgn stamps also don't match, so it's fine


# citation
stackByTable('/Users/clunch/Desktop/NEON_count-plant-aqu.zip')
stackByTable('/Users/clunch/Desktop/NEON_pressure-air.zip')


stackByTable('/Users/clunch/Desktop/NEON_par-quantum-line.zip')
stackByTable('/Users/clunch/Desktop/NEON_gp.zip')
stackByTable('/Users/clunch/Downloads/NEON_pressure-air (1).zip')


wq <- loadByProduct(dpID = 'DP1.20288.001', 
              site = c('WALK'), startdate = '2021-03', 
              enddate = '2021-06', check.size = F,
              package = 'expanded',
              token=Sys.getenv('NEON_TOKEN'))

wq <- loadByProduct(dpID = 'DP1.20288.001', 
                    site = c('WALK'), startdate = '2024-05', 
                    enddate = '2024-07', check.size = F,
                    package = 'expanded',
                    include.provisional = T,
                    token=Sys.getenv('NEON_TOKEN'))

zipsByProduct(dpID = 'DP1.20288.001', 
              site = c('SYCA'), startdate = '2020-02', 
              enddate = '2020-09', check.size = F,
              savepath='/Users/clunch/Desktop',
              token=Sys.getenv('NEON_TOKEN'))
# modified file to mimic changing a field name
wq <- stackByTable('/Users/clunch/Desktop/filesToStack20288',
             savepath='envt')

# token testing
waq <- loadByProduct(dpID='DP1.20288.001', site=c('ARIK','HOPB'), 
                     startdate='2017-03', enddate='2018-03', 
                     package='expanded', check.size=F, token=Sys.getenv('NEON_TOKEN'))

byTileAOP(dpID = "DP3.30015.001", site = "WREF", year = "2017", 
          easting = c(571000,743000,578000), 
          northing = c(5079000,3984000,5080000), 
          savepath='/Users/clunch/Desktop', check.size = FALSE,
          token=Sys.getenv('NEON_TOKEN'))

byTileAOP(dpID = "DP3.30015.001", site = "WREF", year = "2017", 
          easting = c(571000,578000), 
          northing = c(5079000,5080000), 
          savepath='/Users/clunch/Desktop', check.size = FALSE,
          token=Sys.getenv('NEON_TOKEN'))

byTileAOP(dpID = "DP3.30015.001", site = "WREF", year = "2017", 
          easting = c(571000,578000), 
          northing = c(5079000,5080000), 
          savepath='/Users/clunch/Desktop', check.size = FALSE,
          token=NA)

# fake dpID
byTileAOP(dpID = "DP3.30467.001", site = "WREF", year = "2017", 
          easting = c(571000,743000,578000), 
          northing = c(5079000,3984000,5080000), 
          savepath='/Users/clunch/Desktop', check.size = FALSE,
          token=Sys.getenv('NEON_TOKEN'))

# multiple months per year
byFileAOP(dpID='DP3.30015.001', site='KONZ', year=2019, 
          savepath='/Users/clunch/Desktop', token=Sys.getenv('NEON_TOKEN'))

# multiple months per year
byTileAOP(dpID='DP3.30015.001', site='CPER', year=2020, 
          easting = c(523300,519700), 
          northing = c(4513400,4518400), 
          savepath='/Users/clunch/Desktop', token=Sys.getenv('NEON_TOKEN'))

byFileAOP(dpID='DP3.30015.001', site='STEI', year=2022, 
          savepath='/Users/clunch/Desktop', token=Sys.getenv('NEON_TOKEN'))

byFileAOP(dpID='DP3.30025.001', site='SCBI', year=2017, 
          savepath='/Users/clunch/Desktop', token=Sys.getenv('NEON_TOKEN'))

byFileAOP(dpID='DP1.30006.001', site='SJER', year=2021, 
          savepath='/Users/clunch/Dropbox/data/NEON data/AOP/', token=Sys.getenv('NEON_TOKEN'))

zipsByProduct(dpID='DP1.10098.001', site=c('WREF','ABBY'), 
              startdate='2019-01', enddate='2019-12',
              savepath='/Users/clunch/Desktop', token=Sys.getenv('NEON_TOKEN'))
stackByTable('/Users/clunch/Desktop/filesToStack10098')

zipsByProduct(dpID='DP1.10098.001', site=c('WREF','ABBY'), 
              startdate='2019-01', enddate='2019-12', release='RELEASE-2022',
              savepath='/Users/clunch/Desktop', token=Sys.getenv('NEON_TOKEN'))
stackByTable('/Users/clunch/Desktop/filesToStack10098')

# test Aqu shared site code
pcp <- loadByProduct(dpID='DP1.00006.001', site=c('KING','BLDE','ARIK','MCRA','PRPO'),
                     startdate='2019-07', enddate='2019-08', timeIndex=30,
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

part <- loadByProduct(dpID='DP1.00024.001', site=c('KING','BLWA','ARIK','MCRA','TOMB'),
                     startdate='2019-07', enddate='2019-08', timeIndex=30,
                     check.size=T, token=Sys.getenv('NEON_TOKEN'))

part <- loadByProduct(dpID='DP1.00024.001', site='BLWA',
                      startdate='2019-07', enddate='2019-08', timeIndex=30,
                      check.size=T, token=Sys.getenv('NEON_TOKEN'))

part <- loadByProduct(dpID='DP1.00024.001', site=c('KING','BLWA','ARIK','MCRA','TOMB'),
                      startdate='2025-09', enddate='2026-02', timeIndex=30,
                      include.provisional = T,
                      check.size=F, token=Sys.getenv('NEON_TOKEN'))

part <- loadByProduct(dpID='DP1.00024.001', site=c('KING','BLWA','ARIK','MCRA','TOMB'),
                      startdate='2019-07', enddate='2019-08', timeIndex=30,
                      release='RELEASE-2025',
                      check.size=F, token=Sys.getenv('NEON_TOKEN'))
# should not alert anything:
part <- loadByProduct(dpID='DP1.00024.001', site=c('KING','ARIK','MCRA'),
                      startdate='2019-07', enddate='2019-08', timeIndex=30,
                      check.size=F, token=Sys.getenv('NEON_TOKEN'))

# test chem bundle handling
root <- loadByProduct(dpID='DP1.10102.001') # should error
ntrans <- loadByProduct(dpID='DP1.10078.001', check.size=F, token=Sys.getenv('NEON_TOKEN'))


# 2D wind table name
wind <- loadByProduct(dpID='DP1.00001.001', site='NIWO', 
                      startdate='2020-05', enddate='2020-07',
                      check.size=F, token=Sys.getenv('NEON_TOKEN'))


# DATA_FRAME handling
scc <- loadByProduct(dpID = 'DP1.10081.001',
                            startdate = '2018-06',
                            enddate = '2019-06',
                            check.size = FALSE,
                            token = Sys.getenv('NEON_TOKEN'),
                            package = 'expanded')

scc <- loadByProduct(dpID = 'DP1.10081.002',
                     startdate = '2021-06',
                     enddate = '2022-06',
                     site=c('NIWO','WREF','HARV'),
                     check.size = FALSE,
                     token = Sys.getenv('NEON_TOKEN'),
                     package = 'expanded',
                     cloud.mode = T)

fls <- queryFiles(dpID = 'DP1.10081.002',
                     startdate = '2021-06',
                     enddate = '2022-06',
                     site=c('NIWO','WREF','HARV'),
                     token = Sys.getenv('NEON_TOKEN'),
                     package = 'expanded',
                     include.provisional = T)

bcc <- loadByProduct(dpID = 'DP1.20086.001',
                     startdate = '2018-06',
                     enddate = '2019-06',
                     check.size = FALSE,
                     token = Sys.getenv('NEON_TOKEN'),
                     package = 'expanded')

wcc <- loadByProduct(dpID = 'DP1.20141.001',
                     startdate = '2018-06',
                     enddate = '2018-12',
                     check.size = FALSE,
                     token = Sys.getenv('NEON_TOKEN'),
                     package = 'expanded')

fsp <- loadByProduct(dpID='DP1.30012.001',
                     check.size=F, site=c('GUAN','HEAL'),
                     package='expanded',
                     cloud.mode = T,
                     token = Sys.getenv('NEON_TOKEN'))


# more with microbes
smg <- loadByProduct(dpID='DP1.10107.001', startdate='2018-05', enddate='2018-07',
                     package='expanded', check.size=F, token=Sys.getenv('NEON_TOKEN'))



# LOV files
rea <- loadByProduct(dpID='DP1.20190.001', site='WALK', check.size=F)
zipsByProduct(dpID='DP1.20190.001', savepath='/Users/clunch/Desktop')

tpth <- loadByProduct(dpID='DP1.10092.001', site=c('KONZ','KONA'), startdate='2015-01',
                      enddate='2019-12', check.size=F, token=Sys.getenv('NEON_TOKEN'),
                      useFasttime=T)

waq <- loadByProduct(dpID='DP1.20288.001', site=c('ARIK','HOPB'), 
                     startdate='2022-09', enddate='2022-11', 
                     package='expanded', check.size=F, useFasttime=T)

zipsByProduct(dpID='DP1.20288.001', site=c('ARIK','HOPB'), 
              startdate='2022-09', enddate='2022-11', 
              package='expanded', check.size=F, 
              savepath='/Users/clunch/Desktop')

byTileAOP(dpID = "DP3.30006.001", site = "ORNL", year = "2016", 
          easting = 744000, northing = 983000, check.size = FALSE)

byTileAOP(dpID = "DP3.30006.001", site = "ORNL", year = "2016", 
          easting = c(743000,747000), 
          northing = c(3984000,3984000), 
          savepath='/Users/clunch/Desktop', check.size = FALSE)

byTileAOP(dpID = "DP3.30025.001", site = "ORNL", year = "2016", 
          easting = c(743000,747000), 
          northing = c(3984000,3984000), 
          savepath='/Users/clunch/Desktop', check.size = FALSE)

byTileAOP(dpID = "DP3.30015.001", site = "WREF", year = "2017", 
          easting = c(571000,743000,578000), 
          northing = c(5079000,3984000,5080000), 
          savepath='/Users/clunch/Desktop', 
          check.size = FALSE, token=Sys.getenv('NEON_TOKEN'))

byTileAOP(dpID = "DP3.30025.001", site = "WREF", year = "2017", 
          easting = c(571000,578000), 
          northing = c(5079000,5080000), 
          savepath='/Users/clunch/Desktop', 
          check.size = FALSE, token='garbage')

byFileAOP(dpID='DP3.30015.001', site='SJER', year=2017, check.size=F, 
          savepath='/Users/clunch/Desktop')

byFileAOP(dpID='DP3.30019.001', site='OAES', year=2019, check.size=F, 
          savepath='/Users/clunch/Desktop')

# sites that are flown under another site's name
byFileAOP(dpID='DP3.30015.001', site='TREE', year=2017, check.size=F, 
          savepath='/Users/clunch/Desktop')

# sites that are flown under another site's name
byTileAOP(dpID='DP3.30025.001', site='SUGG', year=2018, 
          easting=c(401890,401930), northing=c(3284680,3284690),
          savepath='/Users/clunch/Desktop')



# test for Blandy UTM zones
veg <- loadByProduct(dpID='DP1.10098.001', site='BLAN', check.size=F)
veg.loc <- geoNEON::getLocTOS(veg$vst_mappingandtagging, 'vst_mappingandtagging')
veg.temp <- geoNEON::getLocByName(veg$vst_mappingandtagging, locCol='namedLocation', locOnly=T)
ea <- veg.loc$adjEasting[which(!is.na(veg.loc$adjEasting))]
no <- veg.loc$adjNorthing[which(!is.na(veg.loc$adjNorthing))]
ea <- veg.temp$easting
no <- veg.temp$northing
byTileAOP(dpID='DP3.30015.001', site='BLAN', year=2017, 
          easting=ea, northing=no, buffer=10, savepath='/Users/clunch/Desktop')
# I got 5 tiles. Is that right??
blan1 <- terra::rast('/Users/clunch/Desktop/DP3.30015.001/neon-aop-products/2017/FullSite/D02/2017_BLAN_2/L3/DiscreteLidar/CanopyHeightModelGtif/NEON_D02_BLAN_DP3_752000_4327000_CHM.tif')
blan2 <- terra::rast('/Users/clunch/Desktop/DP3.30015.001/neon-aop-products/2017/FullSite/D02/2017_BLAN_2/L3/DiscreteLidar/CanopyHeightModelGtif/NEON_D02_BLAN_DP3_753000_4327000_CHM.tif')
blan3 <- terra::rast('/Users/clunch/Desktop/DP3.30015.001/neon-aop-products/2017/FullSite/D02/2017_BLAN_2/L3/DiscreteLidar/CanopyHeightModelGtif/NEON_D02_BLAN_DP3_761000_4330000_CHM.tif')
blan4 <- terra::rast('/Users/clunch/Desktop/DP3.30015.001/neon-aop-products/2017/FullSite/D02/2017_BLAN_2/L3/DiscreteLidar/CanopyHeightModelGtif/NEON_D02_BLAN_DP3_762000_4330000_CHM.tif')
blan5 <- terra::rast('/Users/clunch/Desktop/DP3.30015.001/neon-aop-products/2017/FullSite/D02/2017_BLAN_2/L3/DiscreteLidar/CanopyHeightModelGtif/NEON_D02_BLAN_DP3_763000_4330000_CHM.tif')
blan <- terra::merge(blan1, blan2, blan3, blan4, blan5)
terra::plot(blan)
# yes, this is right


# test for data download that should take >1 hour
Sys.time()
byFileAOP(dpID='DP1.30006.001', site='HARV', year=2017, check.size=F, 
          savepath='/Users/clunch/Desktop')
# with token
byFileAOP(dpID='DP1.30006.001', site='HARV', year=2017, check.size=F, 
          savepath='/Users/clunch/Desktop', token=Sys.getenv('NEON_TOKEN'))

# test for data download that should take >1 hour
Sys.time()
zipsByProduct(dpID='DP4.00200.001', site='all', check.size=F, 
          savepath='/Users/clunch/Desktop')


# 2026 update: zips don't expire, only individual files do
Sys.time()
zipsByProduct(dpID='DP1.00094.001', 
                site=c('BARR','BART','CLBJ','GUAN','HARV','HEAL','MOAB','NIWO','SJER','SOAP','UKFS','WREF','YELL'), 
                check.size=F, 
                savepath='/Users/clunch/Desktop',
                timeIndex=1,
                token=token)



csd <- loadByProduct(dpID='DP4.00130.001', site=c('WLOU','BLUE'),
                     startdate='2019-04', enddate='2020-03',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

st <- loadByProduct(dpID='DP1.20206.001', token=Sys.getenv('NEON_TOKEN'))
st <- loadByProduct(dpID='DP1.20206.001', startdate='2020-05', 
                    enddate='2021-07', token=Sys.getenv('NEON_TOKEN'),
                    check.size=F)

fs <- loadByProduct(dpID='DP1.30012.001', check.size=F)

pr <- loadByProduct(dpID='DP1.00024.001', site=c('WREF','ABBY'),
              startdate='2019-12', enddate='2020-08')

saat <- loadByProduct(dpID='DP1.00002.001', site=c('CPER','NIWO'),
                      startdate='2022-05', enddate='2022-08',
                      timeIndex=30, check.size=F, token=Sys.getenv('EXPIRED_TOKEN'))

# test loadByProduct() with timeIndex
dpID <- 'DP1.00002.001'
site <- c('CPER','NIWO')
startdate <- '2022-05'
enddate <- '2022-08'
timeIndex <- 30
check.size <- F
package <- 'basic'
release <- 'current'
cloud.mode <- F
include.provisional <- F
nCores <- 1
token <- Sys.getenv('NEON_TOKEN')
avg <- NA
tabl <- 'all'

tick <- loadByProduct(dpID='DP1.10093.001', site=c('WREF','ABBY'),
                    startdate='2021-07', enddate='2022-06', check.size=F)
tick <- loadByProduct(dpID='DP1.10093.001', site=c('WREF','ABBY'),
                      startdate='2021-01', enddate='2021-12', check.size=F)
tick <- loadByProduct(dpID='DP1.10093.001', site=c('WREF','ABBY'),
                      startdate='2022-01', enddate='2022-12', check.size=F)
tick <- loadByProduct(dpID='DP1.10093.001', site=c('WREF','ABBY'),
                      startdate='2021-07', enddate='2022-06', 
                      include.provisional=T, check.size=F)

tick <- loadByProduct(dpID='DP1.10093.001',
                      startdate='2022-01', enddate='2026-06', 
                      include.provisional = T, check.size=F)

library(ggplot2)
library(dplyr)


tpth <- loadByProduct(dpID='DP1.10092.001',
                      startdate='2021-01', enddate='2026-06', 
                      include.provisional = T, check.size=F)

tp <- tpth$tck_pathogen |>
  group_by(siteID) |>
  summarize(lat = mean(decimalLatitude), long = mean(decimalLongitude),
            pctpos = 100*length(which(testResult=='Positive'))/length(testResult))

gg <- ggplot(data=tp, aes(x=long, y=lat, size=pctpos)) +
  geom_point(alpha=0.5) +
  scale_radius(range = c(1, 10), name="% Positive") +
  xlab('Longitude') + ylab('Latitude')
gg



brd <- loadByProduct(dpID='DP1.10003.001', check.size=F, token=Sys.getenv('NEON_TOKEN'))

brd <- loadByProduct(dpID='DP1.10003.001', site=c('WREF','ABBY'), package='expanded',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'), progress=F)

brd <- loadByProduct(dpID='DP1.10003.001', site=c('WREF','ABBY'), package='expanded',
                     include.provisional=TRUE,
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

brd.p <- loadByProduct(dpID='DP1.10003.001', site=c('WREF','ABBY'), package='expanded',
                       include.provisional=TRUE, release='PROVISIONAL',
                       check.size=F, token=Sys.getenv('NEON_TOKEN'))

fish <- loadByProduct(dpID='DP1.20107.001', site='MART', 
                      include.provisional=T, check.size=F,
                      token=Sys.getenv('EXPIRED_TOKEN'))

fish <- loadByProduct(dpID='DP1.20107.001', site='TOOK', 
                      startdate='2017-01', enddate='2017-12', 
                      check.size=F,
                      token=Sys.getenv('NEON_TOKEN'))

fish <- loadByProduct(dpID='DP1.20107.001', tabl='fsh_perPass',
                      release='LATEST', check.size=F,
                      token=Sys.getenv('LATEST_TOKEN'))

ltr <- loadByProduct(dpID='DP1.10033.001', 
                     startdate='2020-02', enddate='2022-12',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

ltr <- loadByProduct(dpID='DP1.10033.001', site=c('HARV','ABBY'),
                     include.provisional=T, cloud.mode=T,
                     package='expanded',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))
ltrloc <- loadByProduct(dpID='DP1.10033.001', site=c('HARV','ABBY'),
                     include.provisional=T, 
                     package='expanded',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

div <- loadByProduct(dpID='DP1.10058.001', site='BLAN',
                     startdate='2022-01', enddate='2026-12',
                     include.provisional=T,
                     package='expanded',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

div2020 <- loadByProduct(dpID='DP1.10058.001', 
                     startdate='2020-01', enddate='2020-12',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

veg <- loadByProduct(dpID='DP1.10098.001', 
                     startdate='2020-04', enddate='2020-04',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

veg <- loadByProduct(dpID='DP1.10098.001', 
                     startdate='2020-04', enddate='2020-04',
                     release='LATEST', include.provisional=T,
                     check.size=F, token=Sys.getenv('LATEST_TOKEN'))

cfc <- loadByProduct(dpID='DP1.10026.001', package='expanded', 
                     check.size=F, nCores=1, token=Sys.getenv('NEON_TOKEN'))

cfc <- loadByProduct(dpID='DP1.10026.001', package='expanded', 
                     startdate='2020-01', enddate='2022-12',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

cfc <- loadByProduct(dpID='DP1.10026.001', site=c('BLAN','HARV'),
                     check.size=F)

tst <- getSampleTree('AVQkM2txcccfnFvOIWuQJKbDLFELfXIRFAGF9qDSxxY=', token=Sys.getenv('NEON_TOKEN'))
tst <- getSampleTree('AVQkM2txcccfnFvOIWuQJKbDLFELfXIRFAGF9qDSxxY=', token=Sys.getenv('SAMPLES_TOKEN'))
tst <- getSampleTree('A00000000744', idType='barcode', token=Sys.getenv('NEON_TOKEN'))

gwe <- loadByProduct(dpID='DP1.20100.001', site=c('MART','WLOU'),
                    startdate='2019-07', enddate='2019-09', check.size=F, nCores=3)

swe <- loadByProduct(dpID='DP1.20016.001', site=c('MART','WLOU'),
                     startdate='2019-07', enddate='2019-09', check.size=F, nCores=2)

swe <- loadByProduct(dpID='DP1.20016.001', site=c('MART','WLOU'),
                     timeIndex = 30, hor='131',
                     startdate='2019-07', enddate='2019-09', check.size=F)

wch <- loadByProduct(dpID='DP1.20093.001', site=c('ARIK','POSE','MART','WLOU','OKSR','COMO','TOOK'),
                     package='expanded', check.size=F, token=Sys.getenv('PUBLIC_TOKEN'))

wcha <- loadByProduct(dpID='DP1.20093.001', site=c('OKSR','COMO','TOOK'),
                      startdate='2023-01', enddate='2023-12',
                    check.size=F)

dpID <- 'DP1.20093.001'
site <- c('ARIK','POSE')
package <- 'expanded'
startdate <- NA
enddate <- NA
release <- 'current'
avg <- NA
timeIndex <- 'all'
tabl <- 'all'
cloud.mode <- F
include.provisional <- F
token <- Sys.getenv('PUBLIC_TOKEN')
check.size <- F
nCores <- 1

nst <- loadByProduct(dpID='DP1.10045.001', package='expanded',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

herb <- loadByProduct(dpID='DP1.10023.001', package='expanded',
                      site='KONZ',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

wdp <- loadByProduct(dpID='DP1.00013.001', site=c('RMNP','NIWO'),
                     package='expanded', check.size=F)

wdp <- loadByProduct(dpID='DP1.00013.001', check.size=F, token=Sys.getenv('NEON_TOKEN'))

dst <- loadByProduct(dpID='DP1.00017.001', site=c('RMNP','CPER','ONAQ'),
                     startdate='2019-01', enddate='2019-10', check.size=F,
                     avg=60)
dst <- loadByProduct(dpID='DP1.00017.001', site=c('RMNP','CPER','ONAQ'),
                     startdate='2019-01', enddate='2019-10', check.size=F,
                     timeIndex=60)

dst <- loadByProduct(dpID='DP1.00017.001', site='CPER',
                     startdate='2016-05', enddate='2018-06', check.size=F,
                     timeIndex=60)

rh <- loadByProduct(dpID='DP1.00098.001', site='SCBI', startdate='2020-01',
                    enddate='2020-12', check.size=F, 
                    package='expanded',
                    token=Sys.getenv('NEON_TOKEN'))

wss <- loadByProduct(dpID='DP4.00001.001', site=c('NIWO','HARV'),
                     startdate='2023-01', include.provisional = T,
                     check.size = F)
any(duplicated(wss$wss_monthly_temp$yearMonth[which(wss$wss_monthly_temp$siteID=='HARV')]))
#FALSE

alg <- loadByProduct(dpID='DP1.20166.001', check.size=F)
alg.exp <- loadByProduct(dpID='DP1.20166.001', package='expanded', token='garbage')

alg <- loadByProduct(dpID='DP1.20166.001', startdate='2017-05', enddate='2018-08',
                     site=c('MAYF','PRIN'), package='expanded',
                     check.size=F, token='garbage')

veg <- loadByProduct(dpID='DP1.10098.001', site='OSBS', 
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))
v <- aggregate(veg$vst_apparentindividual$individualID, 
               by=list(veg$vst_apparentindividual$eventID,
                       veg$vst_apparentindividual$plantStatus),
               FUN=length)

# no data
veg <- loadByProduct(dpID='DP1.10098.001', site='LAJA', package='expanded',
                     startdate='2018-01', enddate='2018-12',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

wqCheck <- neonUtilities::loadByProduct(dpID = "DP1.20288.001",
                                        site = c("LEWI","MART"),
                                        startdate = "2020-07",
                                        check.size = FALSE,
                                        token=Sys.getenv('NEON_TOKEN'))

nitrate <- loadByProduct(dpID="DP1.20033.001", site="BLDE", startdate="2025-04", enddate="2025-08",
                       include.provisional = T, package="expanded", check.size = F)

plot(nitrate$NSW_15_minute$surfWaterNitrateMean~nitrate$NSW_15_minute$endDateTime, 
     pch='.', cex=1.5, xlab='', ylab='Nitrate concentration', main='Blacktail Deer Creek 2025')

sms <- loadByProduct(dpID='DP1.00094.001', 
                     timeIndex=30,
                     startdate='2018-06', enddate='2018-07',
                     site='NIWO', check.size=F)

buoyT <- loadByProduct(dpID='DP1.20046.001', site='BARC',
                     check.size=F)

senstst <- loadByProduct(dpID='DP1.20042.001', site=c('SYCA','TECR'),
                         startdate='2025-06', enddate='2025-09',
                         include.provisional = T,
                       check.size=F)

senscld <- loadByProduct(dpID='DP1.20042.001', site=c('SYCA','TECR'),
                         startdate='2025-06', enddate='2025-09',
                         include.provisional = T,
                         cloud.mode=T)

sensfls <- queryFiles(dpID='DP1.20042.001', site=c('SYCA','TECR'),
                         startdate='2025-06', enddate='2025-09',
                         include.provisional = T, metadata = T)

sensold <- loadByProduct(dpID='DP1.00024.001', site=c('WREF','HARV'),
                         startdate='2019-06', enddate='2019-09',
                         release='RELEASE-2021',
                         check.size=F)


buoyT <- loadByProduct(dpID='DP1.20046.001', site='BARC',
                       release='RELEASE-2023', check.size=F)

sls <- loadByProduct(dpID='DP1.10086.001', site='TALL',
                     package='expanded', token=Sys.getenv('NEON_TOKEN'),
                     check.size=F)

sls <- loadByProduct(dpID='DP1.10086.001', site='all',
                     startdate='2025-01', enddate='2025-12',
                     package='expanded', token=Sys.getenv('NEON_TOKEN'),
                     include.provisional = T, check.size=F)

bat <- loadByProduct(dpID='DP4.00132.001', startdate='2021-05',
                     enddate='2023-08', release='LATEST', 
                     package='expanded', check.size=F,
                     token=Sys.getenv('LATEST_TOKEN'))

apl <- loadByProduct(dpID='DP1.20066.001', site='MCRA',
                     package='expanded', check.size = F, 
                     release='LATEST',
                     token=Sys.getenv('LATEST_TOKEN'))

div <- loadByProduct(dpID='DP1.10058.001', startdate='2018-01', 
                     enddate='2018-12', token=Sys.getenv('NEON_TOKEN'),
                     check.size=F)
length(which(div$div_10m2Data100m2Data$additionalSpecies=='N'))
length(which(div$div_10m2Data100m2Data$additionalSpecies=='Y'))
div$div_10m2Data100m2Data[which(div$div_10m2Data100m2Data$additionalSpecies=='N'),]

divsub <- div$div_1m2Data[which(div$div_1m2Data$plotID=='SERC_022'),]
divbigsub <- div$div_10m2Data100m2Data[which(div$div_10m2Data100m2Data$plotID=='SERC_022'),]

div <- stackByTable('/Users/clunch/Desktop/NEON_presence-cover-plant.zip', savepath='envt')
setdiff(unique(div$div_1m2Data$plotID), unique(div$div_10m2Data100m2Data$plotID))

# should display message about avg= and download all data
waq <- loadByProduct(dpID='DP1.20288.001', site=c('ARIK','MCRA'),
                     avg=5, check.size=F)

# should fail with informative message
sae <- loadByProduct(dpID='DP4.00200.001', site='WREF', check.size=F)



zipsByProduct(dpID = "DP1.20288.001",
              site = "LEWI",
              startdate = "2020-07",
              check.size = FALSE,
              token=Sys.getenv('NEON_TOKEN'),
              savepath='/Users/clunch/Desktop')
stackByTable('/Users/clunch/Desktop/filesToStack20288')
stackByTable('/Users/clunch/Desktop/NEON_water-quality.zip')

zipsByProduct(dpID='DP1.00041.001', site=c('WREF','ABBY'),
              startdate='2019-07', enddate='2019-09', timeIndex=30,
              savepath='/Users/clunch/Desktop',
              check.size=F)
pr <- stackByTable('/Users/clunch/Desktop/filesToStack00041', nCores=1,
                   saveUnzippedFiles=T, savepath='envt')
stackByTable('/Users/clunch/Desktop/filesToStack00041')

zipsByProduct(dpID='DP1.00002.001', site=c('ARIK','CPER'),
              startdate='2019-07', enddate='2019-08',
              savepath='/Users/clunch/Desktop',
              timeIndex=30, check.size=F)
stackByTable('/Users/clunch/Desktop/filesToStack00002', nCores=1)

saat <- loadByProduct(dpID='DP1.00002.001', site=c('ARIK','CPER'),
                      check.size=F)
zipsByProduct(dpID='DP1.00002.001', site=c('ARIK','CPER'),
              startdate='2019-10', enddate='2020-03',
              savepath='/Users/clunch/Desktop', check.size=F)

# zipsByURI()
zipsByProduct(dpID='DP1.10108.001', site='CPER',
              startdate='2018-07', enddate='2018-07',
              savepath='/Users/clunch/Desktop',
              package='expanded', check.size=F)
stackByTable('/Users/clunch/Desktop/filesToStack10108')
zipsByURI('/Users/clunch/Desktop/filesToStack10108/stackedFiles')

zipsByProduct(dpID='DP1.10107.001', site='YELL',
              startdate='2018-07', enddate='2018-07',
              savepath='/Users/clunch/Desktop',
              package='expanded', check.size=F)
stackByTable('/Users/clunch/Desktop/filesToStack10107')
zipsByURI('/Users/clunch/Desktop/filesToStack10107/stackedFiles')

zipsByProduct(dpID="DP4.00131.001", package="expanded", 
              savepath="/Users/clunch/Desktop", check.size=F)
stackByTable("/Users/clunch/Desktop/filesToStack00131")
zipsByURI("/Users/clunch/Desktop/filesToStack00131/stackedFiles")

# new loadByProduct() -> zipsByURI workflow
bath <- loadByProduct('DP4.00132.001', site=c('TOOK','PRLA'),
                      package='expanded', check.size=F, token=Sys.getenv('NEON_TOKEN'))
zipsByURI(bath, savepath='/Users/clunch/Desktop/bath_zips/')
zipsByURI(bath)

zipsByProduct(dpID='DP1.10098.001', site=c('WREF','ABBY'),
              savepath='/Users/clunch/Desktop')
stackByTable('/Users/clunch/Desktop/filesToStack10098')

zipsByProduct(dpID='DP1.10026.001', site=c('SCBI','WOOD'),
              savepath='/Users/clunch/Desktop', package='expanded',
              check.size=F, token=Sys.getenv('NEON_TOKEN'))
stackByTable('/Users/clunch/Desktop/filesToStack10026', saveUnzippedFiles = T)

zipsByProduct(dpID='DP1.10053.001', site=c('SCBI','WOOD','ONAQ'),
              savepath='/Users/clunch/Desktop', package='expanded',
              check.size=F, token=Sys.getenv('NEON_TOKEN'))

zipsByProduct(dpID='DP1.20288.001',
              savepath='/Users/clunch/Desktop', package='expanded')
stackByTable('/Users/clunch/Desktop/filesToStack20288', nCores=5)

zipsByProduct(dpID='DP1.10092.001', site='KONZ',
              savepath='/Users/clunch/Desktop',
              check.size=F, token=Sys.getenv('NEON_TOKEN'))
stackByTable('/Users/clunch/Desktop/filesToStack10092')
filepath <- '/Users/clunch/Desktop/filesToStack10092'
savepath <- NA
folder <- F
saveUnzippedFiles <- T
dpID <- NA
package <- NA
nCores <- 1

# check release tag usage
zipsByProduct(dpID='DP1.10092.001', site='KONZ',
              savepath='/Users/clunch/Desktop',
              release='RELEASE-2022',
              check.size=F, token=Sys.getenv('NEON_TOKEN'))
zipsByProduct(dpID='DP1.10092.001', site='KONZ',
              savepath='/Users/clunch/Desktop',
              release='garbage',
              check.size=F, token=Sys.getenv('NEON_TOKEN'))


zipsByProduct(dpID='DP1.10081.001', site='KONZ',
              savepath='/Users/clunch/Desktop',
              startdate='2018-01', enddate='2018-12',
              package='expanded',
              check.size=F, token=Sys.getenv('NEON_TOKEN'))

zipsByProduct(dpID='DP1.20126.001', site='TOOK',
              savepath='/Users/clunch/Desktop',
              package='expanded',
              release='LATEST',
              check.size=F, token=Sys.getenv('LATEST_TOKEN'))
stackByTable('/Users/clunch/Desktop/filesToStack20066')

zipsByProduct(dpID='DP1.00017.001', site=c('RMNP','CPER','ONAQ'),
              startdate='2019-01', enddate='2019-10', check.size=F,
              avg=60, savepath='/Users/clunch/Desktop')
stackByTable('/Users/clunch/Desktop/filesToStack00017')
dst <- readTableNEON('/Users/clunch/Desktop/filesToStack00017/stackedFiles/dpsd_60_minutes.csv',
              '/Users/clunch/Desktop/filesToStack00017/stackedFiles/variables_00017.csv')

zipsByProduct(dpID='DP1.20099.001', savepath='/Users/clunch/Desktop')

zipsByProduct(dpID='DP1.10017.001', savepath='/Users/clunch/Desktop',
              site=c('STER','ABBY'), token=Sys.getenv('NEON_TOKEN'))
# expanded - should error
zipsByProduct(dpID='DP1.10017.001', savepath='/Users/clunch/Desktop',
              site=c('STER','ABBY'), token=Sys.getenv('NEON_TOKEN'),
              package='expanded')

zipsByProduct(dpID='DP4.00200.001', site='TEAK', startdate='2018-06', enddate='2018-09',
              savepath='/Users/clunch/Desktop', progress = F)
flux <- stackEddy('/Users/clunch/Desktop/filesToStack00200', progress=F)

flux <- stackEddy('/Users/clunch/Desktop/NEON_eddy-flux.zip')

pres <- stackEddy(filepath='/Users/clunch/Desktop/filesToStack00200/', 
                  level = "dp01", var = "presAtm", avg = 30, metadata=T)

carb <- stackEddy(filepath='/Users/clunch/Desktop/filesToStack00200/', 
                  level = "dp01", var = "co2Turb", avg = 1, metadata=T)

carb <- stackEddy(filepath='/Users/clunch/Desktop/filesToStack00200/', 
                  level = "dp01", var = "co2Turb", avg = 1, metadata=F)

presExp <- stackEddy(filepath='/Users/clunch/Desktop/expanded00200/', 
                  level = "dp01", var = "presAtm", avg = 30, metadata=T)

# can't mix basic and expanded files
dum <- stackEddy(filepath='/Users/clunch/Desktop/mixed_files/',
                 level='dp04', metadata=T)



pres <- loadByProduct(dpID = "DP1.00004.001", site = "PUUM", 
                      startdate = '2021-01', enddate = '2021-12', 
                      timeIndex = 30, package = "basic", check.size = F)

# test SAE expanded package and footprint
zipsByProduct(dpID='DP4.00200.001', site='WREF', startdate='2019-07', enddate='2019-09',
              savepath='/Users/clunch/Desktop', package='expanded',
              token=Sys.getenv('NEON_TOKEN'))
flux <- stackEddy('/Users/clunch/Desktop/expanded00200')
flux <- stackEddy('/Users/clunch/Desktop/expanded00200', metadata=T)
carb <- stackEddy(filepath='/Users/clunch/Desktop/expanded00200/', 
                  level = "dp01", var = "co2Turb", avg = 1, metadata=T)

foot <- footRaster('/Users/clunch/Desktop/expanded00200/NEON.D16.WREF.DP4.00200.001.nsae.2019-07-17.expanded.20221209T034753Z.h5')
terra::plot(foot$WREF.summary, col=topo.colors(24), 
                      levels=0.001*0:24)

# footRaster() on zipped files (not actually designed for this, only works on first pass):
foot <- footRaster('/Users/clunch/Desktop/NEON.D18.BARR.DP4.00200.001.2020-08.expanded.20201207T231300Z.PROVISIONAL')

# footRaster() on portal files
foot <- footRaster('/Users/clunch/Desktop/NEON_eddy-flux.zip')

# footRaster() on zipsByProduct() files:
zipsByProduct(dpID='DP4.00200.001', site='WREF', startdate='2019-09', enddate='2019-09',
              savepath='/Users/clunch/Desktop', package='expanded',
              token=Sys.getenv('NEON_TOKEN'))
foot <- footRaster('/Users/clunch/Desktop/filesToStack00200/')
raster::filledContour(foot$WREF.summary, col=topo.colors(24), 
                      levels=0.001*0:24)

# transposed?
win <- loadByProduct(dpID='DP1.00001.001', site='WREF', 
                     startdate='2019-09', enddate='2019-09',
                     check.size=F, timeIndex=30)
names(win)[1] <- "wsd"
plot(win$wsd$windDirMean[which(win$wsd$verticalPosition=='070')]~win$wsd$endDateTime[which(win$wsd$verticalPosition=='070')], 
     pch=20, xlim=c(as.POSIXct('2019-09-07 00:00'), as.POSIXct('2019-09-07 23:59')))
foot <- footRaster('/Users/clunch/Desktop/filesToStack00200WREF/NEON.D16.WREF.DP4.00200.001.nsae.2019-09-07.expanded.20201011T021357Z.h5')
raster::filledContour(foot$WREF.summary, col=topo.colors(24), 
                      levels=0.001*0:24,
                      xlim=c(580000,583000),
                      ylim=c(5073000,5076000))
raster::filledContour(foot$X.Users.clunch.Desktop.filesToStack00200WREF.NEON.D16.WREF.DP4.00200.001.nsae.2019.09.07.expanded.20201011T021357Z.WREF.dp04.data.foot.grid.turb.20190907T123000Z, col=topo.colors(24), 
                      levels=0.001*0:24,
                      xlim=c(580000,583000),
                      ylim=c(5073000,5076000))
ft <- rhdf5::h5read('/Users/clunch/Desktop/filesToStack00200WREF/NEON.D16.WREF.DP4.00200.001.nsae.2019-09-07.expanded.20201011T021357Z.h5',
              name='/WREF/dp04/data/foot/grid/turb/20190907T123000Z')
filled.contour(ft)
ft1230 <- raster(ft)
raster::filledContour(ft1230)
win$wsd$windDirMean[which(win$wsd$verticalPosition=='070' &
                            win$wsd$endDateTime==as.POSIXct('2019-09-07 12:30'))]
filled.contour(z=ft, xlim=c(0.4,0.6), ylim=c(0.4,0.6))
raster::filledContour(ft1230, xlim=c(0.4,0.6), ylim=c(0.4,0.6))

zvals <- which(ft!=0, arr.ind=T)
summary(zvals)


stackByTable('/Users/clunch/Desktop/filesToStack20099')

stackByTable('/Users/clunch/Desktop/NEON_par.zip')
stackByTable('/Users/clunch/Desktop/NEON_gp.zip')
stackByTable('/Users/clunch/Desktop/NEON_size-dust-particulate.zip')
stackByTable('/Users/clunch/Desktop/filesToStack10026', nCores=1)
stackByTable('/Users/clunch/Desktop/filesToStack00022', nCores=3)
stackByTable('/Users/clunch/Desktop/filesToStack00024', nCores=3)
stackByTable('/Users/clunch/Desktop/filesToStack00024v131', folder=T)

pr30 <- read.csv('/Users/clunch/Desktop/filesToStack00024/stackedFiles/PARPAR_30min.csv')
pr30v131 <- read.csv('/Users/clunch/Desktop/filesToStack00024v131/stackedFiles/PARPAR_30min.csv')
pr30 <- read.csv('/Users/clunch/Desktop/filesToStack00024/stackedFiles/PARPAR_30min.csv')
pr30v131 <- read.csv('/Users/clunch/Desktop/filesToStack00024v131/stackedFiles/PARPAR_30min.csv')
setdiff(names(pr30),names(pr30v131))
pr30key <- paste0(pr30$siteID, pr30$verticalPosition, pr30$endDateTime)
pr131key <- paste0(pr30v131$siteID, pr30v131$verticalPosition, pr30v131$endDateTime)
all(pr30key %in% pr131key)
all(pr131key %in% pr30key)

pr30key <- paste0(pr30$siteID, pr30$verticalPosition, pr30$endDateTime, pr30$PARMean)
pr131key <- paste0(pr30v131$siteID, pr30v131$verticalPosition, pr30v131$endDateTime, pr30v131$PARMean)
all(pr30key %in% pr131key)
all(pr131key %in% pr30key)


getPackage(dpID='DP1.10003.001', site_code='WREF', year_month = '2019-06', savepath='/Users/clunch/Desktop')



# checking for special characters in table_types

checkConv <- function(x) enc2utf8(x)!=x
dum <- apply(table_types, c(1,2), checkConv)
which(dum==TRUE, arr.ind=T)

d <- apply(table_types, c(1,2), Encoding)
which(d=='UTF-8', arr.ind=T)

tools::showNonASCII(table_types)
dum <- apply(table_types, 1, tools::showNonASCII)

checkAscii <- function(x) grepl("[^ -~]", x)
dum <- apply(table_types, c(1,2), checkAscii)
which(dum==TRUE, arr.ind=T)

testmessage <- function(x) {
  if(curl::has_internet()==TRUE) {
    message('yes')
    return(invisible())
  }
  2+2
}


neonDomains <- readOGR("/Users/clunch/data/NEONDomains_0", layer="NEON_Domains")
plot(neonDomains)
neonSites <- read.csv("/Users/clunch/data/field-sites.csv")
points(neonSites$Latitude~neonSites$Longitude, pch=20)


waterChemList <-
  neonUtilities::loadByProduct(
    dpID = "DP1.20093.001",
    site = "GUIL",
    package = 'expanded',
    check.size = FALSE
  )

zipsByProduct(dpID = "DP1.20093.001",
              site = "GUIL",
              package = 'expanded',
              check.size = FALSE,
              savepath='/Users/clunch/Desktop')
stackByTable('/Users/clunch/Desktop/filesToStack20093', saveUnzippedFiles = T)

ECoreFile <- data.table::fread('/Users/clunch/Desktop/filesToStack20093/NEON.D04.GUIL.DP1.20093.001.2015-01.expanded.20220120T173946Z.RELEASE-2022/NEON.EcoCore_CSU.swc_externalLabSummaryData.20211221T195713Z.csv')
FIUFile <- data.table::fread('/Users/clunch/Desktop/filesToStack20093/NEON.D04.GUIL.DP1.20093.001.2020-08.expanded.20220131T153018Z.PROVISIONAL/NEON.Florida_International_University.swc_externalLabSummaryData.20220131T153014Z.csv')
allFile <- data.table::rbindlist(list(ECoreFile, FIUFile), fill=T)
allFile <- data.table::rbindlist(list(FIUFile, ECoreFile), fill=T)

ECoreFile$labSpecificEndDate <- as.POSIXct(ECoreFile$labSpecificEndDate, tz="UTC") # does not enable rbind

# Huggins footRaster -> byTileAOP problem
zipsByProduct(dpID='DP4.00200.001', site='TEAK', startdate='2020-06', enddate='2020-07',
              package='expanded', check.size=F, savepath='/Users/clunch/Desktop', 
              token=Sys.getenv('NEON_TOKEN'))
ft <- footRaster('/Users/clunch/Desktop/filesToStack00200/NEON.D17.TEAK.DP4.00200.001.2020-07.expanded.20220120T173946Z.RELEASE-2022/NEON.D17.TEAK.DP4.00200.001.nsae.2020-07-19.expanded.20211214T215846Z.h5')
raster::extent(ft)


# API errors
req <- httr::GET('https://data.neonscience.org/api/v0/data/DP1.30003.001/TREE/2022-06')
av <- jsonlite::fromJSON(httr::content(req, as='text'))
length(grep('\\s', av$data$files$name))
length(av$data$files$name)
for(i in 1:nrow(av$data$files)) {
  res <- try(httr::HEAD(av$data$files$url[i]), silent=T)
  if(inherits(res, 'try-error')) {
    print(av$data$files$name[i])
  }
}


filepath <- '/Users/clunch/Desktop/filesToStack10003/'
savepath <- NA
folder <- F
saveUnzippedFiles <- FALSE
dpID <- NA
package <- NA
nCores <- 1
useFasttime <- F

# internal neonUtilities version
setwd("/Users/clunch/GitHub/utilities-test-suite/neonUtilities")
install('.')
library(neonUtilities)

ql <- loadByProduct('DP1.00066.001', site=c('HARV','NIWO','WREF','BONA'),
                    startdate='2023-05', enddate='2023-07', include.provisional=T,
                    package='expanded', check.size=F, stack='cert', token=Sys.getenv('CERT_LATEST'))

ql <- loadByProduct(dpID='DP1.00066.001', stack='cert', #release='LATEST',
                    startdate='2021-11', enddate='2022-02', package='expanded',
                    site=c('BART','KONZ','ONAQ','TREE'),
                    token=Sys.getenv('CERT_LATEST'), check.size=F)

ql <- loadByProduct(dpID='DP1.00066.001', stack='cert', release='LATEST',
                    startdate='2016-03', enddate='2016-07', package='expanded',
                    site=c('DSNY','JORN','STER','KONZ'),
                    token=Sys.getenv('CERT_LATEST'), check.size=F)

ql <- loadByProduct(dpID='DP1.00066.001', stack='cert', release='LATEST',
                    startdate='2015-07', enddate='2015-10', #package='expanded',
                    site=c('LAJA','CPER','MOAB','STER'),
                    token=Sys.getenv('CERT_LATEST'), check.size=F)

gg <- ggplot(ql$PARQL_30min, aes(endDateTime, linePARMean, color=horizontalPosition)) +
  geom_line() +
  facet_wrap(~siteID)
gg

gg <- ggplot(ql$PARQL_1min, aes(endDateTime, linePARMean, color=horizontalPosition)) +
  geom_line() +
  facet_wrap(~siteID)
gg

ql <- loadByProduct(dpID='DP1.00066.001', include.provisional=T, stack='cert',
                    startdate='2023-07', enddate='2023-09',
                    site=c('HEAL','MOAB','GUAN'),
                    token=Sys.getenv('CERT_LATEST'), check.size=F)

ql <- loadByProduct(dpID='DP1.00066.001', stack='cert',
                    startdate='2022-04', enddate='2022-09',
                    site=c('HEAL','MOAB','GUAN'),
                    token=Sys.getenv('CERT_LATEST'), check.size=F)

# TEAK location data are partially missing. True on PROD as well; not a pachyderm issue.
qlp <- loadByProduct(dpID='DP1.00066.001', release='LATEST', stack='prod',
                    startdate='2020-04', enddate='2020-09', package='expanded',
                    site=c('RMNP','TEAK'),
                    token=Sys.getenv('LATEST_TOKEN'), check.size=F)

# aqu plant chem
aqc <- loadByProduct(dpID='DP1.20063.001', 
                     startdate='2022-01', package='expanded',
                     site=c('POSE','TECR'),
                     token=Sys.getenv('LATEST_TOKEN'), check.size=F)

apl <- loadByProduct(dpID='DP1.20066.001', 
                     startdate='2022-01', package='expanded',
                     site=c('POSE','TECR'),
                     token=Sys.getenv('LATEST_TOKEN'), check.size=F)

aqp <- loadByProduct(dpID='DP1.20163.001', 
                     startdate='2022-01', package='expanded',
                     site=c('POSE','TECR'),
                     token=Sys.getenv('LATEST_TOKEN'), check.size=F)


swcs <- loadByProduct(dpID='DP1.00094.001', site='WREF',
                      startdate='2024-05', enddate='2024-06', 
                      timeIndex = 30, package='expanded', 
                      hor=c('003','004'), ver=c('505','506'),
                      check.size=F)

swcsf <- queryFiles(dpID='DP1.00094.001', site='WREF',
                      startdate='2024-05', enddate='2024-06', 
                      timeIndex = 30, package='expanded', 
                      hor=c('003','004'), ver=c('505','506'),
                      metadata = T)



# SAE iso updates
startDate <- "2023-05"
endDate <- "2023-09"
zipsByProduct(dpID="DP4.00200.001", site=c('NIWO','BONA','WREF','ORNL','KONA'), 
              startdate=startDate,
              enddate=endDate, check.size = F, include.provisional = T,
              savepath = '/Users/clunch/Desktop')

eddy <- stackEddy(filepath='/Users/clunch/Desktop/filesToStack00200/',
                level="dp01", var="rtioMoleDryCo2", avg=6)

v <- getVarsEddy('/Users/clunch/Desktop/filesToStack00200/NEON.D16.WREF.DP4.00200.001.nsae.2024-07.basic.20260115T230259Z.h5')

eddy <- stackEddy(filepath='/Users/clunch/Desktop/filesToStack00200/NEON.D06.KONA.DP4.00200.001.nsae.2023-09.basic.20231011T212329Z.h5',
                  level="dp01", var="rtioMoleDryCo2", avg=6)


# SIM
sim <- loadByProduct(dpID='DP1.10111.001', site=c('ONAQ','WREF','BONA','DELA','ARIK','SUGG','TOOK','BLWA'), 
                     startdate='2021-06', enddate='2021-08', 
                     include.provisional=T, package='expanded',
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))


# buoy RH
RHT <- loadByProduct(dpID='DP1.20046.001', site=c('PRLA','TOOK'), 
                     startdate='2023-06', enddate='2023-08', 
                     include.provisional=T,
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

RH <- loadByProduct(dpID='DP1.20271.001', site=c('PRLA','TOOK'), 
                     startdate='2023-06', enddate='2023-08', 
                     include.provisional=T,
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

# invert bycatch
fsh <- loadByProduct(dpID='DP1.20107.001', site=c('GUIL','CUPE'), 
                    include.provisional=T,
                    check.size=F, token=Sys.getenv('NEON_TOKEN'))

# barcoding
mb <- loadByProduct(dpID='DP1.10038.001', site=c('BART','GRSM'), 
                     startdate='2022-05', include.provisional=T,
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

bb <- loadByProduct(dpID='DP1.10020.001', site=c('BART','GRSM'), 
                    startdate='2022-05', include.provisional=T,
                    check.size=F, token=Sys.getenv('NEON_TOKEN'))

# weird join
bb <- loadByProduct(dpID='DP1.20163.001', site=c('CRAM'), 
                    include.provisional=F,
                    check.size=F, token=Sys.getenv('NEON_TOKEN'))
list2env(bb, .GlobalEnv)
alg <- joinTableNEON(alg_fieldData, alg_domainLabChemistry)
algall <- joinTableNEON(alg, alg_algaeExternalLabDataPerSample, 
                        name1='alg_domainLabChemistry',
                        name2='alg_algaeExternalLabDataPerSample')


# site management
sim <- loadByProduct(dpID='DP1.10111.001', site='HARV', include.provisional=T,
                     check.size=F, token=Sys.getenv('NEON_TOKEN'))

eventType <- 'fire'
site <- 'all'
startdate <- NA
enddate <- NA
metadata <- T
release <- 'current'
include.provisional <- T
token <- NA

sim <- byEventSIM(eventType='fire', site=c('BIGC','TECR','TEAK','SJER','SOAP'),
                  include.provisional = T)

sim <- byEventSIM(eventType='fire', site=c('BIGC','TECR','TEAK','SJER','SOAP'),
                  release='RELEASE-2025')

veg <- loadByProduct(dpID='DP1.10098.001', site='GRSM', 
                     check.size=F, 
                     token=Sys.getenv('NEON_TOKEN'))
vstat <- aggregate(veg$vst_apparentindividual$individualID, 
                   by=list(veg$vst_apparentindividual$eventID,
                           veg$vst_apparentindividual$plantStatus),
                   FUN=length)
veff <- aggregate(veg$vst_apparentindividual$plotID, 
                   by=list(veg$vst_apparentindividual$eventID),
                   FUN=function(x) {length(unique(x))})
names(vstat) <- c('eventID','plantStatus','count')
vstat$perplotcount <- NA
for (i in vstat$eventID) {
  vstat$perplotcount[which(vstat$eventID==i)] <- 
    vstat$count[which(vstat$eventID==i)]/
    veff$x[which(veff$Group.1==i)]
}



zipsByProduct(dpID="DP4.00200.001", site="OAES", 
              startdate="2022-01", enddate="2022-06",
              package="expanded", check.size=F,
              savepath="/Users/clunch/Desktop")
foot <- footRaster("/Users/clunch/Desktop/filesToStack00200/")

foot <- footRaster('/Users/clunch/Desktop/NEON_eddy-flux.zip')
foot <- footRaster("/Users/clunch/Desktop/filesToStack00200/NEON.D11.OAES.DP4.00200.001.nsae.2022-01-06.expanded.20240121T104953Z.h5")


# query endpoint
urlltst <- queryFiles(dpID='DP1.10098.001', site=c('WREF','NIWO','TEAK'),
                      package='basic', release='RELEASE-2025', 
                      #tabl='vst_apparentindividual',
                      token=Sys.getenv('NEON_TOKEN'))

# site management by event type
Sys.time()
events <- byEventSIM('fire', site=c('SOAP','SJER','TEAK','BIGC','TECR'),
                     include.provisional=T, token=Sys.getenv('NEON_TOKEN'))
Sys.time()


# arrow fun
library(arrow)
library(dplyr)
library(ggplot2)
mamds <- datasetQuery(dpID='DP1.10072.001', site='TREE',
                     package='basic', #release='RELEASE-2025', 
                     tabl='mam_pertrapnight', 
                     include.provisional = T,
                     token=Sys.getenv('NEON_TOKEN'))
mamTREE <- mamds |> 
  filter(!is.na(taxonID)) |> 
  select(tagID, taxonID, scientificName) |>
  distinct() |>
  collect()

mamTREE <- mamds |>
  collect()

mamds <- datasetQuery(dpID='DP1.10072.001', site='TREE',
                      package='basic', 
                      tabl='mam_pertrapnight', 
                      include.provisional = T,
                      all.string=T,
                      token=Sys.getenv('NEON_TOKEN'))
mamTREEstring <- mamds |>
  collect()

mamtab <- loadByProduct(dpID='DP1.10072.001', site='TREE',
                       package='basic', #release='RELEASE-2025', 
                       tabl='mam_pertrapnight', 
                       include.provisional = T,
                       token=Sys.getenv('NEON_TOKEN'))

mamfls <- queryFiles(dpID='DP1.10072.001', site='TREE',
                      package='basic',
                      tabl='mam_pertrapnight', 
                      include.provisional = T,
                     metadata=F,
                      token=Sys.getenv('NEON_TOKEN'))



swds <- datasetQuery(dpID='DP1.00094.001', site='SJER',
                    package='basic', release='RELEASE-2025', 
                    startdate='2024-04', enddate='2024-06',
                    tabl='SWS_30_minute', hor="002", ver="501",
                    token=Sys.getenv('NEON_TOKEN'))

swmean <- swds |> 
  filter(VSWCFinalQF==0) |>
  select(endDateTime, VSWCMean) |> 
  mutate(dat = date(endDateTime)) |>
  group_by(dat) |>
  summarize(swmean = mean(VSWCMean, na.rm=T)) |>
  collect()

gg <- ggplot(swmean, aes(dat, swmean)) +
  geom_line()
gg


invds <- datasetQuery(dpID='DP1.20120.001', site='all',
                     package='expanded', release='current', 
                     tabl='inv_taxonomyProcessed', 
                     include.provisional = TRUE,
                     token=Sys.getenv('NEON_TOKEN'))
invds %>% nrow()
dum <- invds %>% compute()

tckds <- datasetQuery(dpID='DP1.10092.001', site='all',
                      package='expanded', release='current', 
                      tabl='tck_pathogen', 
                      include.provisional = TRUE,
                      token=Sys.getenv('NEON_TOKEN'))
tckds %>% nrow()

ltrlabds <- datasetQuery(dpID='DP1.10033.001', site='all',
                      package='expanded', release='current', 
                      tabl='lig_externalSummary', 
                      include.provisional = TRUE,
                      token=Sys.getenv('NEON_TOKEN'))
liglab <- ltrlabds |>
  collect()

invfile <- read.csv('/Users/clunch/Desktop/NEON.D10.ARIK.DP1.20120.001.inv_taxonomyProcessed.2023-11.expanded.20250204T000151Z.csv')
varfile <- read.csv('/Users/clunch/Desktop/NEON.D10.ARIK.DP1.20120.001.variables.20250204T000151Z.csv')
setdiff(varfile$fieldName[which(varfile$table=='inv_taxonomyProcessed')], names(invfile))
setdiff(names(invfile), varfile$fieldName[which(varfile$table=='inv_taxonomyProcessed')])

varfilenew <- read.csv('/Users/clunch/Desktop/NEON.D06.MCDI.DP1.20120.001.variables.20250410T221216Z.csv')
setdiff(varfilenew$fieldName[which(varfilenew$table=='inv_taxonomyProcessed')], names(invfile))
setdiff(names(invfile), varfilenew$fieldName[which(varfilenew$table=='inv_taxonomyProcessed')])

invds <- datasetQuery(dpID='DP1.20120.001', site='COMO',
                      package='expanded', release='LATEST', 
                      tabl='inv_taxonomyProcessed', 
                      include.provisional = TRUE,
                      token=Sys.getenv('LATEST_TOKEN'))
invds %>% nrow()
invtab <- invds %>% collect()

invds <- queryFiles(dpID='DP1.20120.001', site='COMO',
                    package='expanded', release='LATEST', 
                    tabl='inv_taxonomyProcessed', 
                    include.provisional = TRUE,
                    metadata=F,
                    token=Sys.getenv('LATEST_TOKEN'))

inv <- loadByProduct(dpID='DP1.20120.001', site='COMO',
                    package='expanded', release='LATEST', 
                    include.provisional = TRUE,
                    check.size = F,
                    token=Sys.getenv('LATEST_TOKEN'))

## implementing cloud mode
dum <- zipsByProduct(dpID='DP1.30012.001', package='expanded', cloud.mode=T,
                     include.provisional = T, token = Sys.getenv('NEON_TOKEN'))

dum <- queryFiles(dpID='DP1.30012.001',
                  package='expanded',
                  include.provisional = T,
                  token=Sys.getenv('NEON_TOKEN'))


dpID <- 'DP1.10072.001'
site <- 'BLAN'
package <- 'basic'
release <- 'current'
timeIndex <- "all"
tabl <- "mam_pertrapnight"
metadata <- TRUE
startdate <- NA
enddate <- NA
hor <- NA
ver <- NA
include.provisional <- T
token <- Sys.getenv("NEON_TOKEN")
all.string <- FALSE

dpID <- 'DP1.20107.001'
site <- 'SYCA'
package <- 'basic'
release <- 'current'
tabl <- "fsh_fieldData"
startdate <- NA
enddate <- NA
hor <- NA
ver <- NA
include.provisional <- F
token <- Sys.getenv("NEON_TOKEN")
all.string <- FALSE

fishds <- datasetQuery(dpID='DP1.20107.001', site='SYCA',
                      package='basic', 
                      tabl='fsh_fieldData', 
                      include.provisional = T,
                      all.string=F,
                      token=Sys.getenv('NEON_TOKEN'))

fishds <- datasetQuery(dpID='DP1.20107.001', site='SYCA',
                       package='basic', 
                       tabl='fsh_fieldData', 
                       release='RELEASE-2026',
                       all.string=F,
                       token=Sys.getenv('NEON_TOKEN'))


# AOP queryFiles()
dum <- queryFiles(dpID='DP3.30015.001',
                  site='SJER',
                  startdate='2023-01',
                  enddate='2023-12',
                  include.provisional = T,
                  token=Sys.getenv('NEON_TOKEN'))


# testing datasetQuery() edge cases
ds_mam_pertrapnight <- datasetQuery(
  dpID = 'DP1.10072.001',
  site = 'BLAN',
  package = "basic",
  tabl = "mam_pertrapnight",
  release = "current",
  include.provisional = TRUE,
  token = Sys.getenv("NEON_TOKEN"))

ds_mam_pertrapnight %>% nrow()
mam <- ds_mam_pertrapnight %>% collect()

ds_mam_pertrapnight <- datasetQuery(
  dpID = 'DP1.10072.001',
  site = 'BLAN',
  package = "basic",
  tabl = "mam_pertrapnight",
  release = "current",
  include.provisional = TRUE,
  all.string = T,
  token = Sys.getenv("NEON_TOKEN"))

mamstr <- ds_mam_pertrapnight %>% collect()

fls <- queryFiles(dpID = 'DP1.10072.001',
                  site = 'BLAN',
                  package = "basic",
                  #tabl = "mam_pertrapnight",
                  #metadata=F,
                  release = "current",
                  include.provisional = TRUE,
                  token = Sys.getenv("NEON_TOKEN"))


mamcl <- loadByProduct(dpID = 'DP1.10072.001',
                  site = 'BLAN',
                  package = "basic",
                  release = "current",
                  include.provisional = TRUE,
                  cloud.mode=T,
                  check.size = F,
                  token = Sys.getenv("NEON_TOKEN"))

zipsByProduct(dpID = 'DP1.10072.001',
              site = 'BLAN',
              package = "basic",
              release = "current",
              include.provisional = TRUE,
              check.size = F,
              savepath = '/Users/clunch/Desktop',
              token = Sys.getenv("NEON_TOKEN"))
mam <- stackByTable('/Users/clunch/Desktop/filesToStack10072', savepath='envt')


veg <- loadByProduct(dpID = 'DP1.10098.001',
                     site = 'BLAN',
                     package = "basic",
                     release = "current",
                     include.provisional = TRUE,
                     cloud.mode=T,
                     check.size = F,
                     token = Sys.getenv("NEON_TOKEN"))

# testing read of inconsistent files
library(dplyr)
load_all()

mamold <- '/Users/clunch/Desktop/NEON.D02.BLAN.DP1.10072.001.mam_pertrapnight.2022-08.expanded.20241118T070304Z.csv'
varold <- '/Users/clunch/Desktop/NEON.D02.BLAN.DP1.10072.001.variables.20241118T070304Z.csv'
mamnew <- '/Users/clunch/Desktop/NEON.D02.BLAN.DP1.10072.001.mam_pertrapnight.2024-10.expanded.20250604T223649Z.csv'
varnew <- '/Users/clunch/Desktop/NEON.D02.BLAN.DP1.10072.001.variables.20250604T223649Z.csv'
schemaold <- schemaFromVar(varold, 'mam_pertrapnight', 'expanded')
schemanew <- schemaFromVar(varnew, 'mam_pertrapnight', 'expanded')

# old file with new schema - extra column in schema
ds <- arrow::open_csv_dataset(sources=mamold, 
                              schema=schemanew, 
                              convert_options=arrow::csv_convert_options(
                                include_columns=schemanew$names,
                                include_missing_columns=TRUE),
                              skip=1)
ds %>% nrow()
# doesn't work - include_missing_columns seems to be ignored

# read in each separately and then stack??
dsold <- arrow::open_csv_dataset(sources=mamold, 
                                 schema=schemaold,
                                 skip=1)
dsnew <- arrow::open_csv_dataset(sources=mamnew, 
                                 schema=schemanew,
                                 skip=1)
ds <- arrow::open_csv_dataset(list(dsold, dsnew), 
                              unify_schemas = T,
                              skip=0)
# add filename?
datf <- dplyr::mutate(.data=ds, file=arrow::add_filename())
dattab <- data.frame(dplyr::collect(datf))

ds %>% nrow()
d <- ds %>% collect()
# hooray


dpID <- 'DP1.10098.001'
tabl <- 'vst_mappingandtagging'
include.provisional <- TRUE
site <- c('WREF','SJER','NIWO','DEJU','LAJA')
check.size <- F
startdate <- NA
enddate <- NA
package <- "basic"
release <- "current"
timeIndex <- "all"
cloud.mode <- FALSE
nCores <- 1
forceParallel <- FALSE
token <- NA_character_
useFasttime <- FALSE
avg <- NA

# site-all and lab tables in datasetQuery()
# site-all
fls <- queryFiles(dpID='DP1.10098.001', site=c('HARV','BART'), 
                  startdate='2021-01', metadata=F,
                  tabl='vst_mappingandtagging')

mat <- datasetQuery(dpID='DP1.10098.001', site=c('HARV','BART','WREF'),
                    startdate='2022-01', tabl='vst_mappingandtagging', 
                    include.provisional=T)
veg <- mat |> 
  filter(!is.na(taxonID)) |> 
  select(siteID, taxonID, scientificName) |>
  distinct() |>
  collect()

# lab
cfds <- datasetQuery(dpID='DP1.10026.001', site=c('HARV','WREF'),
                    tabl='bgc_CNiso_externalSummary', 
                    package='expanded',
                    include.provisional=T)
cfl <- cfds |> 
  filter(analyte=='d13C') |>
  collect()


# bugs
slds <- datasetQuery(dpID='DP1.10086.001', site='all',
                     tabl='sls_soilCoreCollection', 
                     startdate='2025-03', enddate='2025-03',
                     package='expanded',
                     include.provisional=T)
slall <- slds |> 
  collect()


btds <- datasetQuery(dpID='DP1.00005.001', site='WREF',
                     tabl='IRBT_30_minute', hor='000', ver='030',
                     startdate='2023-05', enddate='2023-09',
                     package='basic', token=Sys.getenv('NEON_TOKEN'))
btdat <- btds |>
  collect()

btt <- loadByProduct(dpID='DP1.00005.001', site='WREF',
                     timeIndex = 30,
                     startdate='2023-05', enddate='2023-09',
                     package='basic', token=Sys.getenv('NEON_TOKEN'))


# deshpande
soil_mois_data <- loadByProduct(dpID = "DP1.00094.001",
                                site = "HARV",
                                startdate = "2023-01",
                                enddate = "2023-03",
                                package="basic",
                                release = "current",
                                check.size = FALSE,
                                timeIndex = 30,
                                tabl="all",
                                include.provisional=FALSE,
                                nCores = 2,
                                forceParallel = TRUE,
                                cloud.mode = TRUE,
                                useFasttime=FALSE)

# time stamp OSqc error
soil <- loadByProduct(  dpID='DP1.10086.001',  check.size=F,   
                            startdate = "2025-03",  
                            enddate = "2025-03",  
                            site = "all",  package='expanded',  
                            release = "LATEST",  
                            token = Sys.getenv('LATEST_TOKEN'))


swds <- datasetQuery(dpID="DP1.00094.001", 
                     site="SJER", package="basic",
                     hor="002", ver="501",
                     startdate="2023-01", enddate="2023-12",
                     tabl="SWS_30_minute",
                     release="RELEASE-2025")
swSJER <- swds |>
  collect()

plot(swSJER$VSWCMean~swSJER$endDateTime, type="l")

dpID <- 'DP1.00094.001'
site <- 'SJER'
startdate <- '2023-01'
enddate <- '2023-12'
tabl <- 'SWS_30_minute'
hor <- '002'
ver <- '501'
package <- 'basic'
release <- 'RELEASE-2025'
include.provisional <- F
token <- NA_character_


swds <- datasetQuery(dpID="DP1.00094.001", 
                     site="SJER", package="expanded",
                     hor="004", ver="502",
                     startdate="2023-01", enddate="2023-12",
                     tabl="SWS_30_minute",
                     release="RELEASE-2025")

swSJER <- swds |>
  collect()

plot(swSJER$VSWCMean~swSJER$endDateTime, type="l")

swmean <- swds |> 
  filter(VSWCFinalQF==0) |>
  select(endDateTime, VSWCMean) |> 
  mutate(dat = date(endDateTime)) |>
  group_by(dat) |>
  summarize(swdaily = mean(VSWCMean, na.rm=T)) |>
  arrange(dat) |>
  collect()

plot(swmean$swdaily~swmean$dat, type="l")


# should fail
swds <- datasetQuery(dpID="DP1.00094.001", 
                     site=c("SJER","TEAK"), package="basic",
                     hor="002", ver="501",
                     startdate="2023-01", enddate="2023-12",
                     tabl="SWS_30_minute",
                     release="RELEASE-2025")

swds <- datasetQuery(dpID="DP1.00094.001", 
                     site="SJER", package="basic",
                     hor=c("002","003"), ver="501",
                     startdate="2023-01", enddate="2023-12",
                     tabl="SWS_30_minute",
                     release="RELEASE-2025")

swds <- datasetQuery(dpID="DP1.00094.001", 
                     site="SJER", package="basic",
                     hor="002", ver=c("501","502"),
                     startdate="2023-01", enddate="2023-12",
                     tabl="SWS_30_minute",
                     release="RELEASE-2025")

# ais maintenance
getHorVer("DP1.20288.001", "TECR")
amds <- datasetQuery(dpID="DP1.20288.001", 
                     site="TECR", package="expanded",
                     hor="102", ver="100",
                     startdate="2023-01", enddate="2023-12",
                     tabl="ais_maintenance",
                     release="RELEASE-2025")

amds <- datasetQuery(dpID="DP1.20288.001", 
                     site="TECR", package="expanded",
                     startdate="2023-01", enddate="2023-12",
                     tabl="ais_maintenance",
                     release="RELEASE-2025")
amTECR <- amds |>
  collect()



# tick pathogens
Sys.time()
tickpath <- loadByProduct(dpID="DP1.10092.001", 
                          release="RELEASE-2025",
                          check.size=F,
                          token=Sys.getenv("NEON_TOKEN"))
Sys.time()

pathsite <- tickpath$tck_pathogen |>
  filter(testResult=="Positive") |>
  select(siteID, testPathogenName) |>
  distinct() |>
  collect()


# neon_cloud() capabilities
swds <- neon_cloud("SWS_30_minute", product="DP1.00094.001",
                  site="SJER", start_date="2023-01-01", end_date="2023-12-31",
                  release="RELEASE-2025")


brd <- neon_cloud("brd_countdata", product="DP1.10003.001")

brd |> 
  distinct(siteID, scientificName) |> 
  count(siteID, sort=TRUE) |> 
  collect()



dpID <- "DP1.10055.001"
site <- "HARV"
tabl <- "phe_perindividual"
package <- "basic"
release <- "RELEASE-2025"
include.provisional <- FALSE
token <- Sys.getenv("NEON_TOKEN")

urlset <- queryFiles(dpID=dpID, site=site, 
                     package=package, release=release,
                     timeIndex="all", tabl=tabl, metadata=FALSE,
                     include.provisional=include.provisional, 
                     token=token)



tempchain <- loadByProduct(  dpID='DP1.20264.001',  check.size=F,   
                        startdate = "2024-05",  
                        enddate = "2024-07",  
                        cloud.mode = T,
                        site = "TOOK",  package='basic',  
                        include.provisional = T,
                        token = Sys.getenv('NEON_TOKEN'))


wqds <- datasetQuery(dpID="DP1.20288.001",
             site = "CRAM",
             hor="001", ver="103",
             tabl="waq_instantaneous",
             package="basic",
             release="current",
             include.provisional = TRUE,
             token=Sys.getenv("NEON_TOKEN"))


divds <- datasetQuery(dpID='DP1.10058.001', 
                     tabl='div_1m2Data',
                     token=Sys.getenv('NEON_TOKEN'))

lich <- divds |>
  select(siteID, endDate, eventID, otherVariables, percentCover) |>
  filter(otherVariables %in% c('lichen','biocrustLichen')) |>
  group_by(siteID) |>
  summarize(meanCover = mean(percentCover, na.rm=T)) |>
  collect()

fsd <- read.csv('/Users/clunch/data/NEON_Field_Site_Metadata_20250930.csv')
lf <- merge(lich, fsd, by.x='siteID', by.y='site_id', all=F)
lf$mean_annual_temperature <- gsub('°C', '', lf$mean_annual_temperature_C)


plot(lf$mean_annual_temperature, lf$mean_annual_precipitation_mm, type="n",
     xlab='Mean annual temperature', ylab='Mean annual precipitation')
text(lf$mean_annual_temperature, lf$mean_annual_precipitation_mm, 
     labels=lf$siteID, cex=lf$meanCover*0.1)


iso  <- stackEddy('/Users/clunch/Desktop/filesToStack00200',
                    level="dp01", avg=6, var=c("dlta13CCo2","dlta18OH2o"))


barc <- loadByProduct('DP1.20126.001', site=c('ARIK','POSE','COMO','MCRA'),
                      startdate='2021-01', enddate='2022-12',
                      check.size = F, package='expanded', token=Sys.getenv('NEON_TOKEN'))


options(timeout=300)
micro <- loadByProduct(dpID="DP1.10081.002", 
                       site="SJER",
                       startdate="2023-01",
                       enddate="2023-12",
                       package="expanded",
                       include.provisional=T,
                       check.size=F)

frameadd <- data.frame(table=c('MCT','MCT'), 
                       fieldName=c('otherScientificName','accession'), 
                       description=c('Other scientific name, not included in the NEON constrained taxon tables. This is the name of the lowest level taxonomic rank that can be determined',''),
                       dataType=c('string','string'),
                       units=c(NA,NA),
                       downloadPkg=c('expanded','expanded'),
                       pubFormat=c('asIs','asIs'))


fsp <- stackByTable('/Users/clunch/Desktop/NEON_spectra-field.zip', savepath='envt')
fbdup <- removeDups(fsp$fsp_boutMetadata, variables=fsp$variables_30012, table='fsp_boutMetadata')
fsmdup <- removeDups(fsp$fsp_sampleMetadata, variables=fsp$variables_30012, table='fsp_sampleMetadata')
all(fsp$fsp_boutMetadata$siteID %in% fsp$fsp_sampleMetadata$siteID)
all(fsp$fsp_boutMetadata$siteID %in% fsp$fsp_spectralData$siteID)

mcc <- stackByTable('/Users/clunch/Desktop/NEON_comm-microbe-soil.zip', savepath='envt')
View(mcc$mcc_soilPerSampleTaxonomy_16S)

mct <- stackByTable('/Users/clunch/Desktop/NEON_tax-microbe-surfacewater.zip', savepath='envt')
View(mct$mct_surfaceWaterPerSampleTaxonomy_ITS)


devtools::install_github('NEONScience/NEON-utilities/neonUtilities', ref='token-dev')

# re-start R
# no env variable - public API
library(neonUtilities)
brd <- loadByProduct('DP1.10003.001', site='PUUM',
                     release='RELEASE-2026', check.size=F)

# re-start R
# internal API - tokenless LATEST access
# need to be on the VPN for this one
Sys.setenv(NEON_API_URL = 'https://portal-public-api.internal.portal-prod.gcp.neoninternal.org/api/v0/')
library(neonUtilities)
brd <- loadByProduct('DP1.10003.001', site='PUUM',
                     release='LATEST', check.size=F)

# re-start R
# CERT API
# try to download test data product that only exists on CERT
Sys.setenv(NEON_API_URL = 'https://cert-data.neonscience.org/api/v0/')
library(neonUtilities)
tax <- loadByProduct('DP1.10300.001', 
                     include.provisional=T,
                     check.size=F)


for(i in unique(shared_aquatic$site)) {
  if('DP1.00006.001' %in% shared_aquatic$product[which(shared_aquatic$site==i)]) {
    shared_aquatic <- dplyr::add_row(shared_aquatic, site=i, 
                                     towerSite=unique(shared_aquatic$towerSite[which(shared_aquatic$site==i)]),
                                     product='DP1.00044.001',
                                     .before=which(shared_aquatic$site==i & shared_aquatic$product=='DP1.00006.001'))
    shared_aquatic <- dplyr::add_row(shared_aquatic, site=i, 
                                     towerSite=unique(shared_aquatic$towerSite[which(shared_aquatic$site==i)]),
                                     product='DP1.00045.001',
                                     .before=which(shared_aquatic$site==i & shared_aquatic$product=='DP1.00006.001'))
  }
}


dpID <- 'DP1.20016.001'
site <- "MART"
startdate <- NA
enddate <- NA
package <- "basic"
release <- "current"
timeIndex <- 30
tabl <- "all"
hor <- NA
ver <- NA
metadata <- TRUE
include.provisional <- T
token <- NA_character_

dpID <- 'DP3.30015.001'
site <- 'SJER'
startdate <- '2020-01'
enddate <- '2026-12'
package <- 'basic'
release <- 'current'
timeIndex <- 'all'
tabl <- 'all'
hor <- NA
ver <- NA
metadata <- T
include.provisional <- T
token <- NA_character_

fls <- queryFiles(dpID = 'DP1.10081.002',
                  startdate = '2021-06',
                  enddate = '2022-06',
                  site=c('NIWO','WREF','HARV'),
                  token = Sys.getenv('NEON_TOKEN'),
                  package = 'expanded',
                  metadata=T,
                  simplify.outputs = F,
                  include.provisional = T)

fls <- queryFiles(dpID = 'DP3.30015.001',
                  startdate = '2021-06',
                  enddate = '2022-06',
                  site=c('NIWO','WREF','HARV','BLAN','SJER','WOOD'),
                  token = Sys.getenv('NEON_TOKEN'),
                  package = 'basic',
                  include.provisional = T)

fls <- queryFiles(dpID = 'DP4.00200.001',
                  startdate = '2021-06',
                  enddate = '2022-06',
                  site=c('NIWO','WREF','HARV','BLAN','SJER','WOOD'),
                  token = Sys.getenv('NEON_TOKEN'),
                  package = 'basic',
                  include.provisional = T)

fls <- queryFiles(dpID = 'DP4.00200.001',
                  startdate = '2024-06',
                  enddate = '2025-06',
                  site=c('NIWO','SJER'),
                  token = Sys.getenv('NEON_TOKEN'),
                  package = 'expanded',
                  include.provisional = T)

