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
 <xsl:template name="tkhaiFooter-BCTC200-LienTuc">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>Người lập biểu</b><br/>(Ký, họ tên) 
							
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>Kế toán trưởng </b><br/>(Ký, họ tên) 
									
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập, ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'yyyy')"/></i><br/>
									<b>Giám đốc </b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/giamDoc"/>
									<br/>
			</td>
	    </table>		
				
		</div>
	</xsl:template><xsl:template name="tkhaiFooter-BCTC200-KoLienTuc">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>Người lập biểu</b><br/>(Ký, họ tên) 
							
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongKhongLienTuc/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>Kế toán trưởng </b><br/>(Ký, họ tên) 
									
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongKhongLienTuc/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập, ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongKhongLienTuc/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongKhongLienTuc/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongKhongLienTuc/ngayLap,'yyyy')"/></i><br/>
									<b>Giám đốc </b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongKhongLienTuc/giamDoc"/>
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
	
		<xsl:call-template name="tkhaiHeader-plucBCTC200">
		<xsl:with-param name="mauTKhai" select="'B 03b – DN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO LƯU CHUYỂN TIỀN TỆ GIỮA NIÊN ĐỘ HỢP NHẤT  '"/>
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

<xsl:if test="$tkchinh/hoatDongLienTuc = 'true' or $tkchinh/hoatDongLienTuc = '1'">
<xsl:call-template name="tkhaiFooter-BCTC200-LienTuc">   
</xsl:call-template>
<div><b>Số chứng chỉ hành nghề: <xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/soChungChiHanhNghe"/></b></div><br/>
<div><b>Đơn vị cung cấp dịch vụ kế toán: <xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/donViCCapDVuKToan"/></b></div><br/>		<br/>
</xsl:if>

<xsl:if test="$tkchinh/hoatDongKhongLienTuc = 'true' or $tkchinh/hoatDongKhongLienTuc = '1'">
<xsl:call-template name="tkhaiFooter-BCTC200-KoLienTuc">   
</xsl:call-template>
<div><b>Số chứng chỉ hành nghề: <xsl:value-of select="$tkchinh/CDKT_HoatDongKhongLienTuc/soChungChiHanhNghe"/></b></div><br/>
<div><b>Đơn vị cung cấp dịch vụ kế toán: <xsl:value-of select="$tkchinh/CDKT_HoatDongKhongLienTuc/soChungChiHanhNghe"/></b></div><br/>		<br/>
</xsl:if>

<div class="phanky">
 <tr><td colspan="3"> <xsl:value-of select="$pluc02/PhanKy/ngayLap"/></td> </tr>
 <tr>
 <td> <xsl:value-of select="$pluc02/PhanKy/nguoiLapBieu"/> </td>
<td> <xsl:value-of select="$pluc02/PhanKy/keToanTruong"/> </td>
<td> <xsl:value-of select="$pluc02/PhanKy/giamDoc"/> </td>
  </tr>
</div><br/>
<div><b><i>Ghi chú:</i></b> Đối với người lập biểu là các đơn vị dịch vụ kế toán phải ghi rõ Số chứng chỉ hành nghề, tên và địa chỉ Đơn vị cung cấp dịch vụ kế toán. Người lập biểu là cá nhân ghi rõ Số chứng chỉ hành nghề..</div>
<div class="ghichu">((*) Nội dung các chỉ tiêu và mã số của báo cáo này như các chỉ tiêu của Báo cáo lưu chuyển tiền tệ năm - Mẫu B03 –DN</div><br/>
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>
</xsl:template>		
</xsl:stylesheet>