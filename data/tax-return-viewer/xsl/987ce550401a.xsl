<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC133">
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
						<b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b>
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
 <xsl:template name="tkhaiFooter-BCTC133">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>NGƯỜI LẬP BIỂU</b><br/>(Ký, Ghi rõ họ tên) 
							
									<br/><xsl:value-of select="$tkchinh/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>KẾ TOÁN TRƯỞNG </b><br/>(Ký, Ghi rõ họ tên) 
									
									<br/><xsl:value-of select="$tkchinh/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'yyyy')"/></i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b><br/><i>(Ký, Ghi rõ họ tên, Đóng dấu) </i>
								
									<br/><xsl:value-of select="$tkchinh/nguoiDaiDienTheoPhapLuat"/>
									<br/>
			</td>
	    </table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 24/2017/TT-BTC ngày 28/3/2017 của Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL3" select="''"/>
		

<!-- LƯU CHUYỂN TIỀN TỆ GIÁN TIẾP  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_KQHDSXKD">	
	<xsl:variable name="pluc01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_KQHDSXKD"/>	
	
	<xsl:call-template name="tkhaiHeader-plucBCTC133">
		<xsl:with-param name="mauTKhai" select="'B02 - HTX'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH '"/>
		<xsl:with-param name="ghiChuPL" select="''"/>
	 </xsl:call-template>
	  
	<div class="ndungtkhai_div">
	<div class="content">
    <div class="align-r"><i>Đơn vị tiền: đồng Việt Nam</i></div><br/>
    
    <table class="tkhai_table">
        <tr>
            <td class="align-c"><b>CHỈ TIÊU </b></td>
            <td class="align-c"><b>Mã số </b></td>
            <td class="align-c"><b>Thuyết minh </b></td>
            <td class="align-c"><b>Năm nay </b></td>
            <td class="align-c"><b>Năm trước </b></td>
        </tr>
<tr>
			<td class="align-c">1</td>
			<td class="align-c">2</td>
			<td class="align-c">3</td>
			<td class="align-c">4</td>
			<td class="align-c">5</td>
		</tr>
        <tr>    
            <td>1. Doanh thu hoạt động sản xuất kinh doanh</td>
            <td class="align-c">01</td>            
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct01"/></td>
        </tr>
         <tr>    
            <td>2. Các khoản giảm trừ doanh thu</td>
            <td class="align-c">02</td>            
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct02"/></td>
        </tr>
         <tr>    
            <td>3. Doanh thu thuần hoạt động sản xuất kinh doanh (10= 01-02)</td>
            <td class="align-c">10</td>
            
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct10"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct10"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct10"/></td>
        </tr>
         <tr>    
            <td>4. Giá vốn hàng bán</td>
            <td class="align-c">11</td>
            
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct11"/></td>
        </tr>
         <tr>    
            <td>5. Chi phí quản lý kinh doanh</td>
            <td class="align-c">12</td>
            
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct12"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct12"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct12"/></td>
        </tr>
         <tr>    
            <td>6. Kết quả hoạt động sản xuất kinh doanh (20=10-11-12)</td>
            <td class="align-c">20</td>
            
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct20"/></td>
        </tr>
         <tr>    
            <td>7. Thu nhập khác</td>
            <td class="align-c">31</td>
            
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct31"/></td>
        </tr>
        <tr>        
            <td>8. Chi phí khác</td>
            <td class="align-c">32</td>

            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct32"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct32)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct32)"/></td>
        </tr>
         <tr>        
            <td>9. Lợi nhuận khác (40 = 31 - 32)</td>
            <td class="align-c">40</td>

            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct40"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct40)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct40)"/></td>
            </tr>
             <tr>        
            <td>10. Doanh thu hoạt động tín dụng nội bộ</td>
            <td class="align-c">41</td>

            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct41"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct41)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct41)"/></td>
            </tr>
             <tr>        
            <td>11. Chi phí hoạt động tín dụng nội bộ</td>
            <td class="align-c">42</td>

            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct42"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct42)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct42)"/></td>
            </tr>
              <tr>        
            <td>12. Lợi nhuận từ hoạt động tín dụng nội bộ (45 = 41 - 42)</td>
            <td class="align-c">45</td>

            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct45"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct45)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct45)"/></td>
            </tr>
              <tr>        
            <td>13. Lợi nhuận kế toán trước thuế (50 = 20 + 40 + 45)</td>
            <td class="align-c">50</td>

            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct50"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct50)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct50)"/></td>
            </tr>
              <tr>        
            <td>14. Chi phí thuế TNDN</td>
            <td class="align-c">51</td>

            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct51"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct51)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct51)"/></td>
            </tr>
              <tr>        
            <td>15. Lợi nhuận sau thuế thu nhập doanh nghiệp (60=50 - 51)</td>
            <td class="align-c">60</td>

            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct60"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamNay/ct60)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc01/NamTruoc/ct60)"/></td>
            </tr>
 </table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC133">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>

</xsl:template>		
</xsl:stylesheet>