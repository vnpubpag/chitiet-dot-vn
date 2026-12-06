<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC99_LCTT">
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
					<p>Đơn vị báo cáo: <xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></p>
					<p>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>,<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></p>
					
					</td>
					<tr>
			<td style="width:30%;text-align:center">
				<b>Mẫu số B03b – DNSN</b>

<br/><i>(Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính)</i>
				
            </td>
		
		</tr>
					
				</tr>
				
				<tr>
				<td class="align-c" colspan="2">
					<br/>
		<b>
						BÁO CÁO LƯU CHUYỂN TIỀN TỆ<br/>(Dạng tóm lược)
						 </b>
						
					</td>
				</tr>
				<!-- <tr>
					<td class="align-c" colspan="2">
					
					Kỳ kế toán từ ngày <xsl:value-of select="ihtkk:stringDatetime($denNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($denNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
					</td>
				</tr> -->
				<tr>
					<td class="align-c" colspan="2">
						<b/> Kỳ kế toán từ ngày <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/>  đến ngày <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>) 
					</td>
				</tr>
				
			</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC99_GND">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
			<table width="100%">
				<td class="align-c" width="30%">								
                                    <b>Người lập</b><br/>(Ký, họ tên) 
									<br/><xsl:value-of select="$tkchinh/PhanKy/nguoiLapBieu"/>
									<br/>
				</td>       
				<td class="align-c" width="30%">								
                                    <b>Kế toán trưởng </b><br/>(Ký,  họ tên) 
									<br/><xsl:value-of select="$tkchinh/PhanKy/keToanTruong"/>
									<br/>
				</td>       
				<td class="align-c" width="40%">								
                                    <i>Phê duyệt ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'dd')"/> 
									tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'mm')"/> 
									năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'yyyy')"/></i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b><br/><i>(Ký, họ tên, đóng dấu) </i>
									<br/><xsl:value-of select="$tkchinh/PhanKy/NguoiDaiDien"/>
									<br/>
				</td>
			</table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành theo Thông tư số 200/2014/TT-BTC Ngày 22/12/2014 của Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL1" select="''"/>
		
		
<!-- KẾT QUẢ HOẠT ĐỘNG SẢN XUẤT KINH DOANH  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_LCTT">	
	<xsl:variable name="pluc02" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_LCTT"/>	
	
		<xsl:call-template name="tkhaiHeader-plucBCTC99_LCTT">
		<xsl:with-param name="mauTKhai" select="'B 03b – DN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO LƯU CHUYỂN TIỀN TỆ GIỮA NIÊN ĐỘ  '"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL1"/>
	  </xsl:call-template>
	  
	<div class="ndungtkhai_div">
	<div class="content">
<!--    <div class="align-c"><b>BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH </b></div>	<br/>
    <div class="align-c"><b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></div>	<br/> -->
<br/>
<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c" rowspan="2"><b>Chỉ tiêu </b></td>
            <td class="align-c" rowspan="2"><b>Mã số</b></td>
            <td class="align-c" rowspan="2"><b>Thuyết minh </b></td>
            <td class="align-c" colspan="2"><b>Quý</b></td>
            <td class="align-c" colspan="2"><b>Luỹ kế từ đầu năm đến cuối quý này </b></td>
        </tr>
       <tr>
            <td class="align-c"><b>Năm nay </b></td>
            <td class="align-c"><b>Năm trước </b></td>  
            <td class="align-c"><b>Năm nay </b></td>
            <td class="align-c"><b>Năm trước </b></td>
        </tr> 
        <tr>
            <td class="align-c">1</td>
            <td class="align-c">2</td>
            <td class="align-c">3</td>
            <td class="align-c">4 </td>
            <td class="align-c">5 </td>
            <td class="align-c">6 </td>
            <td class="align-c">7 </td>
        </tr>
        <tr>
            <td>1. Lưu chuyển tiền thuần từ hoạt động kinh doanh</td>
            <td class="align-c">20</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamNay/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamTruoc/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamNay/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamTruoc/ct20"/></td>
        </tr>
          <tr>
            <td>2. Lưu chuyển tiền thuần từ hoạt động đầu tư</td>
            <td class="align-c">30</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct30"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamNay/ct30"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamTruoc/ct30"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamNay/ct30"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamTruoc/ct30"/></td>
        </tr>
           <tr>
            <td>3. Lưu chuyển tiền thuần từ hoạt động tài chính</td>
            <td class="align-c">40</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct40"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamNay/ct40"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamTruoc/ct40"/></td>
           <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamNay/ct40"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamTruoc/ct40"/></td>
        </tr>
           <tr>
            <td>4. Lưu chuyển tiền thuần trong kỳ(50= 20+30+40)</td>
            <td class="align-c">50</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct50"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamNay/ct50"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamTruoc/ct50"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamNay/ct50"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamTruoc/ct50"/></td>
        </tr>
            <tr>
            <td>5. Tiền và tương đương tiền đầu kỳ</td>
            <td class="align-c">60</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct60"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamNay/ct60"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamTruoc/ct60"/></td>
    		<td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamNay/ct60"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamTruoc/ct60"/></td>
        </tr>
            <tr>
            <td>6. Ảnh hưởng của thay đổi tỷ giá hối đoái quy đổi ngoại tệ </td>
            <td class="align-c">61</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct61"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamNay/ct61"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamTruoc/ct61"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamNay/ct61"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamTruoc/ct61"/></td>
        </tr>
            <tr>
            <td>7. Ảnh hưởng của việc tái phân loại các khoản tương đương tiền cuối kỳ</td>
            <td class="align-c">62</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct62"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamNay/ct62"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamTruoc/ct62"/></td>
     		<td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamNay/ct62"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamTruoc/ct62"/></td>
        </tr>
           <tr>
            <td>8. Tiền và tương đương tiền cuối kỳ (70 = 50+60+61+62)</td>
            <td class="align-c">70</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamNay/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/QuyNamTruoc/ct70"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamNay/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/LuyKeNamTruoc/ct70"/></td>
        </tr>
 </table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC99_GND">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>  
</xsl:if>
</xsl:template>		
</xsl:stylesheet>