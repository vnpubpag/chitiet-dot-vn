<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC41_KQHDSXKD">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<table class="ttinnnt_table">
					<tr>
						<td class="align-c" rowSpan="2">
							<p>TÊN CƠ QUAN CẤP TRÊN: <xsl:value-of select="$tkchinh/tendonvicaptren"/></p>
							<p><b>ĐƠN VỊ BÁO CÁO: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/></b></p>
						</td>
						<tr>
							<td style="width:30%;text-align:center">
								<b>Mẫu số: B02-BCTC/XH-TT</b>
								<br/><i>(Ban hành kèm theo Thông tư số 41/2022/TT-BTC ngày 05 tháng 7 năm 2022 của Bộ trưởng Bộ Tài chính)</i>
							</td>
						</tr>
					</tr>
					<tr>
						<td class="align-c" colspan="2">
								<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
							<br/>-------------------------
						</td>
					</tr>
					<tr>
						<td class="align-c" colspan="2">
							<br/>
							<b>BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH</b>
						</td>
					</tr>
					<tr>
						<td class="align-c" colspan="2">
							Năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
						</td>
					</tr>
					<br/>
				</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC41">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
			<table width="100%">
				<td class="align-c" width="33%">								
                                    <b>NGƯỜI LẬP BIỂU</b><br/>(Ký, họ tên) 
							
									<br/><br/><br/><xsl:value-of select="$tkchinh/PhanKy/nguoiLapBieu"/>
									<br/>
				</td>       
				<td class="align-c" width="33%">								
                                    <b>KẾ TOÁN TRƯỞNG/PHỤ TRÁCH KẾ TOÁN</b><br/>(Ký, họ tên) 
									
									<br/><br/><br/><xsl:value-of select="$tkchinh/PhanKy/keToanTruong"/>
									<br/>
				</td>       
				<td class="align-c" width="33%">								
                                    <i>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'dd')"/> 
									tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'mm')"/> 
									năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'yyyy')"/></i><br/>
									<b>THỦ TRƯỞNG ĐƠN VỊ</b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/><xsl:value-of select="$tkchinh/PhanKy/thuTruongDonVi"/>
									<br/>
				</td>
			</table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 41/2022/TT-BTC ngày 05 tháng 7 năm 2022 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL1" select="''"/>
				<xsl:call-template name="tkhaiHeader-plucBCTC41_KQHDSXKD">
		<xsl:with-param name="mauTKhai" select="'B02-BCTC/XH-TT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH'"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL1"/>
	  </xsl:call-template>
		
<!-- KẾT QUẢ HOẠT ĐỘNG SẢN XUẤT KINH DOANH  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_BCKQHDKD">	
	<xsl:variable name="pluc01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_BCKQHDKD"/>	
  
	<div class="ndungtkhai_div">
	<div class="content">

<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
			<td class="align-c"><b>STT</b></td>
            <td class="align-c"><b>Chỉ tiêu</b></td>
            <td class="align-c"><b>Mã số</b></td>
            <td class="align-c"><b>Thuyết minh</b></td>
			<td class="align-c"><b>Năm nay</b></td>
            <td class="align-c"><b>Năm trước</b></td>
        </tr>
        <tr>
			<td class="align-c">A</td>
            <td class="align-c">B</td>
			<td class="align-c">C</td>
            <td class="align-c">D</td>
            <td class="align-c">1</td>
            <td class="align-c">2</td>
        </tr>
	   <tr>
            <td class="align-c">1</td>
			<td>Doanh thu từ tài trợ</td>
            <td class="align-c">500</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct500"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct500)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct500)"/></td>
        </tr> 
		<tr>
            <td class="align-c">2</td>
			<td>Doanh thu từ NSNN cấp</td>
            <td class="align-c">510</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct510"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct510)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct510)"/></td>
        </tr>
		<tr>
            <td class="align-c">3</td>
			<td>Thặng dư/thâm hụt hoạt động tài chính</td>
            <td class="align-c">520</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct520"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct520)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct520)"/></td>
        </tr>
		<tr>
            <td class="align-c"/>
			<td>- Doanh thu tài chính</td>
            <td class="align-c">521</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct521"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct521)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct521)"/></td>
        </tr>
		<tr>
            <td class="align-c"/>
			<td>- Chi phí tài chính</td>
            <td class="align-c">522</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct522"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct522)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct522)"/></td>
        </tr>
        <tr>
            <td class="align-c">4</td>
			<td>Thặng dư/thâm hụt hoạt động sản xuất kinh doanh và cung cấp dịch vụ</td>
            <td class="align-c">530</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct530"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct530)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct530)"/></td>
        </tr>
		<tr>
            <td class="align-c"/>
			<td>- Doanh thu</td>
            <td class="align-c">531</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct531"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct531)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct531)"/></td>
        </tr>
		<tr>
            <td class="align-c"/>
			<td>- Chi phí</td>
            <td class="align-c">532</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct532"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct532)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct532)"/></td>
        </tr>
		<tr>
            <td class="align-c">5</td>
			<td>Thặng dư/thâm hụt khác</td>
            <td class="align-c">540</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct540"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct540)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct540)"/></td>
        </tr>
		<tr>
            <td class="align-c"/>
			<td>- Thu nhập khác</td>
            <td class="align-c">541</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct541"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct541)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct541)"/></td>
        </tr>
		<tr>
            <td class="align-c"/>
			<td>- Chi phí khác</td>
            <td class="align-c">542</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct542"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct542)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct542)"/></td>
        </tr>
		<tr>
            <td class="align-c">6</td>
			<td>Chi phí hoạt động xã hội, từ thiện</td>
            <td class="align-c">550</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct550"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct550)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct550)"/></td>
        </tr>
		<tr>
            <td class="align-c">7</td>
			<td>Chi phí quản lý bộ máy</td>
            <td class="align-c">560</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct560"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct560)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct560)"/></td>
        </tr>
		<tr>
            <td class="align-c">8</td>
			<td>Chi phí thuế TNDN</td>
            <td class="align-c">570</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct570"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct570)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct570)"/></td>
        </tr>
        <tr>
            <td class="align-c">9</td>
			<td>Thặng dư/thâm hụt trong năm của đơn vị</td>
            <td class="align-c">580</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct580"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct580)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct580)"/></td>
        </tr>
		<tr>
            <td class="align-c"/>
			<td>- Bổ sung nguồn vốn hoạt động xã hội, từ thiện</td>
            <td class="align-c">581</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct581"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct581)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct581)"/></td>
        </tr>
		<tr>
            <td class="align-c"/>
			<td>- Bổ sung nguồn vốn quản lý bộ máy</td>
            <td class="align-c">582</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct582"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct582)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct582)"/></td>
        </tr> 
		<tr>
            <td class="align-c"/>
			<td>- Bổ sung khác</td>
            <td class="align-c">583</td>
			<td class="align-c"><xsl:value-of select="$pluc01/ThuyetMinh/ct583"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct583)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct583)"/></td>
        </tr>  			 
    </table>
 </div>	
 </div>
    <br/><br/>
	
	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC41">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>
</xsl:template>
</xsl:stylesheet>