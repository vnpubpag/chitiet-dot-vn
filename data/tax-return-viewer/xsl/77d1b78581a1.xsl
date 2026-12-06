<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC200">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<!-- mới -->
				<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<b>PHỤ LỤC</b>
					</td>
					<td style="width:17% vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>(<i>
									<xsl:value-of select="$moTaBieuMau"/>
								</i>)
                    </div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL1"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<i>
							<xsl:value-of select="$ghiChuPL"/>
						</i>
					</td>
				</tr>
				<!-- end -->
				<tr>
					<td class="align-c" colspan="3">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<b>[02] Tên người nộp thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">
						<b>[03]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC200-GND">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>Người lập biểu</b><br/>(Ký, họ tên) 
							
									<br/><br/><br/><xsl:value-of select="$tkchinh/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>Kế toán trưởng </b><br/>(Ký, họ tên) 
									
									<br/><br/><br/><xsl:value-of select="$tkchinh/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập, ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'yyyy')"/></i><br/>
									<b>Giám đốc </b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/><xsl:value-of select="$tkchinh/giamDoc"/>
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

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_KQHDSXKD">	
	<xsl:variable name="pluc01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_KQHDSXKD"/>	
	
		<xsl:call-template name="tkhaiHeader-plucBCTC200">
		<xsl:with-param name="mauTKhai" select="'B 02a – DN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH GIỮA NIÊN ĐỘ HỢP NHẤT '"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL1"/>
	  </xsl:call-template>
	  
	<div class="ndungtkhai_div">
	<div class="content">
<!--    <div class="align-c"><b>BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH </b></div>	<br/>
    <div class="align-c"><b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></div>	<br/> -->
    <table class="tkhai_table">
        <tr>
            <td class="align-c" rowspan="2"><b>Chỉ tiêu </b></td>
            <td class="align-c" rowspan="2"><b>Mã số</b></td>
            <td class="align-c" rowspan="2"><b>Thuyết minh </b></td>
            <td class="align-c" colspan="2"><b>Quý <xsl:value-of select="substring-before($kyKKhai, '/')"/> </b></td>
            <td class="align-c" colspan="2"><b>Lũy kế từ đầu năm đến cuối quý này </b></td>
        </tr>
       <tr>
            <td class="align-c"><b>Năm nay </b></td>
            <td class="align-c"><b>Năm trước </b></td>
            <td class="align-c"><b>Năm nay </b></td>
            <td class="align-c"><b>Năm trước</b></td>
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
            <td>1. Doanh thu bán hàng và cung cấp dịch vụ</td>
            <td class="align-c">01</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct01"/></td>
             <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct01"/></td>
        </tr>
          <tr>
            <td>2. Các khoản giảm trừ doanh thu</td>
            <td class="align-c">02</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct02"/></td>
        </tr>
          <tr>
            <td><b>3. Doanh thu thuần về bán hàng và cung cấp dịch vụ (10= 01-02)</b></td>
            <td class="align-c"><b>10</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct10"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamNay/ct10"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamTruoc/ct10"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamNay/ct10"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct10"/></b></td>
        </tr>
           <tr>
            <td>4. Giá vốn hàng bán</td>
            <td class="align-c">11</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct11"/></td>
        </tr>
           <tr>
            <td><b>5. Lợi nhuận gộp về bán hàng và cung cấp dịch vụ (20=10 - 11)</b></td>
            <td class="align-c"><b>20</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct20"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamNay/ct20"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamTruoc/ct20"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamNay/ct20"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct20"/></b></td>
        </tr>
            <tr>
            <td>6. Doanh thu hoạt động tài chính</td>
            <td class="align-c">21</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct21"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct21"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct21"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct21"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct21"/></td>
        </tr>
            <tr>
            <td>7. Chi phí tài chính</td>
            <td class="align-c">22</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct22"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct22"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct22"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct22"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct22"/></td>
        </tr>
            <tr>
            <td>- Trong đó: Chi phí lãi vay </td>
            <td class="align-c">23</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct23"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct23"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct23"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct23"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct23"/></td>
        </tr>
            <tr>
            <td>8. Chi phí bán hàng</td>
            <td class="align-c">25</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct25"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct25"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct25"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct25"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct25"/></td>
        </tr>
            <tr>
            <td>9. Chi phí quản lý doanh nghiệp</td>
            <td class="align-c">26</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct26"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct26"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct26"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct26"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct26"/></td>
        </tr>
       
          <tr>
            <td><b>10 Lợi nhuận thuần từ hoạt động kinh doanh{30 = 20 + (21 - 22) - (25 + 26)}</b></td>
            <td class="align-c"><b>30</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct30"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamNay/ct30"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamTruoc/ct30"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamNay/ct30"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct30"/></b></td>
        </tr>
           <tr>
            <td>11. Thu nhập khác</td>
            <td class="align-c">31</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct31"/></td>
        </tr>
            <tr>
            <td>12. Chi phí khác</td>
            <td class="align-c">32</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct32"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct32"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct32"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct32"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct32"/></td>
        </tr>
           <tr>
            <td><b>13. Lợi nhuận khác (40 = 31 - 32)</b></td>
            <td class="align-c"><b>40</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct40"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamNay/ct40"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamTruoc/ct40"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamNay/ct40"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct40"/></b></td>
        </tr>
           <tr>
            <td><b>14. Tổng lợi nhuận kế toán trước thuế (50 = 30 + 40)</b></td>
            <td class="align-c"><b>50</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct50"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamNay/ct50"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamTruoc/ct50"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamNay/ct50"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct50"/></b></td>
        </tr>
          <tr>
            <td>15. Chi phí thuế TNDN hiện hành</td>
            <td class="align-c">51</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct51"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct51"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct51"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct51"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct51"/></td>
        </tr>
           <tr>
            <td>16. Chi phí thuế TNDN hoãn lại</td>
            <td class="align-c">52</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct52"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct52"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct52"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct52"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct52"/></td>
        </tr>
         <tr>
            <td><b>17. Lợi nhuận sau thuế thu nhập doanh nghiệp (60=50 – 51 - 52)</b></td>
            <td class="align-c"><b>60</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct60"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamNay/ct60"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/QuyNamTruoc/ct60"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamNay/ct60"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct60"/></b></td>
        </tr>
         <tr>
            <td>18. Lãi cơ bản trên cổ phiếu (*)</td>
            <td class="align-c">70</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct70"/></td>
        </tr>
        <tr>
            <td>19. Lãi suy giảm trên cổ phiếu (*)</td>
            <td class="align-c">71</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct71"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamNay/ct71"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/QuyNamTruoc/ct71"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct71"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct71"/></td>
        </tr>
        
 </table>
 </div>	
 </div>
    <br/><br/>

<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC200-GND">   
</xsl:call-template>
<br/>
<div><b>Số chứng chỉ hành nghề: <xsl:value-of select="$tkchinh/soChungChiHanhNghe"/></b></div><br/>
<div><b>Đơn vị cung cấp dịch vụ kế toán: <xsl:value-of select="$tkchinh/donViCCapDVuKToan"/></b></div><br/>		<br/>
		
<div><b><i>Ghi chú: </i></b> <br/> (*) Nội dung các chỉ tiêu và mã số trên báo cáo này tương tự như các chỉ tiêu của Báo cáo kết quả hoạt động kinh doanh năm - Mẫu số B02 – DN.<br/>
Đối với người lập biểu là các đơn vị dịch vụ kế toán phải ghi rõ Số chứng chỉ hành nghề, tên và địa chỉ Đơn vị cung cấp dịch vụ kế toán. Người lập biểu là cá nhân ghi rõ Số chứng chỉ hành nghề.<br/>
</div>
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>
</xsl:template>
</xsl:stylesheet>