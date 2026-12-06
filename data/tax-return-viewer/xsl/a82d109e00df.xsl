<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-pluc-bk01">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="ghiChuPL"/>
       
        <div class="header_div">			
            <table class="tb_header">						
                <tr>
            <td style="width:80%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai"/>
                        </b>
                        <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
                    </div>
                </div>	
            </td>
			 
        </tr>
                
                <tr>
                    <td class="bketitle" colspan="1">
                        <b>
                            <xsl:value-of select="$tenPL"/>
                        </b>
                    </td>
                </tr>
                <tr>
                    <td class="align-c" colspan="1">
                        <i>
                            <xsl:value-of select="$ghiChuPL"/>
                        </i>
                    </td>
                </tr>
                <tr>
                    <td>
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>1. Tên tổ chức, cá nhân: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></b>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>2. Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></b>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>3. Các loại hoá đơn chưa sử dụng: </b>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter-bc26ac">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>	
	 <div>Cam kết báo cáo tình hình sử dụng hóa đơn trên đây là đúng sự thật, nếu sai, đơn vị chịu hoàn toàn trách nhiệm trước pháp luật.</div>
        <table width="100%">
            <tr>
                <td class="align-c"><b>Người lập biểu</b></td>
                <td class="align-c"><i>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'yyyy')"/></i></td>						
            </tr>
			<tr>
				<td class="align-c"><i>(Ký, ghi rõ họ, tên)</i></td>
				<td class="align-c"><b>ĐẠI DIỆN THEO PHÁP LUẬT</b></td>
			</tr>     
			<tr>
				<td class="align-c"><xsl:value-of select="$tkchinh/nguoiLapBieu"/></td>
				<td class="align-c"><i>(Ký, ghi rõ họ, tên và đóng dấu)</i></td>
			</tr>      
			<tr>
				<td/>
				<td class="align-c">
				<xsl:value-of select="$tkchinh/nguoiDaiDien"/></td>
			</tr>             
	    </table>
	</xsl:template>    
  
	<xsl:template match="/">
	
        <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 39/2014/TT-BTC ngày 31/3/2014 của Bộ Tài chính'"/>
		 
		<!--start phu luc BK01/AC - BẢNG KÊ CHI TIẾT HÓA ĐƠN CỦA TỔ CHỨC, CÁ NHÂN ĐẾN THỜI ĐIỂM QUYẾT TOÁN HÓA ĐƠN
  -->
	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_BK_01AC_01">	
		<xsl:variable name="pluc01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_BK_01AC_01"/>
			<xsl:call-template name="tkhaiHeader-pluc-bk01">
		<xsl:with-param name="mauTKhai" select="'BK01/AC'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT HOÁ ĐƠN CỦA TỔ CHỨC, CÁ NHÂN ĐẾN THỜI ĐIỂM QUYẾT TOÁN HOÁ ĐƠN '"/>
		<xsl:with-param name="ghiChuPL" select="'(Đính kèm báo cáo tình hình sử dụng hoá đơn BC26/AC)'"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">	
			<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tên loại hóa đơn</b></td>
							<td class="align-c"><b>Ký hiệu mẫu</b></td>
							<td class="align-c"><b>Ký hiệu hóa đơn</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến số</b></td>							
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
						</tr>
				        <tr>
				            <td class="align-c"><b>I</b></td>
							<td colspan="6"><b>HOÁ ĐƠN HẾT GIÁ TRỊ SỬ DỤNG</b></td>
						</tr>		
                        <xsl:for-each select="$pluc01/HDonHetGTriSDung/ChiTietHoaDon">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td><xsl:value-of select="tenHoaDon"/></td>
								<td class="align-c"><xsl:value-of select="kyHieuMau"/></td>
								<td class="align-c"><xsl:value-of select="kyHieuHD"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuong)"/></td>
								<td class="align-c"><xsl:value-of select="tuSo"/></td>
								<td class="align-c"><xsl:value-of select="denSo"/></td>								
							</tr>
						</xsl:for-each>
						<tr>
						    <td class="align-c"><b>II</b></td>
							<td colspan="6"><b>HOÁ ĐƠN ĐĂNG KÝ TIẾP TỤC SỬ DỤNG </b></td>
						</tr>		
                        <xsl:for-each select="$pluc01/HDonDKiTiepSDung/ChiTietHoaDon">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td><xsl:value-of select="tenHoaDon"/></td>
								<td class="align-c"><xsl:value-of select="kyHieuMau"/></td>
								<td class="align-c"><xsl:value-of select="kyHieuHD"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuong)"/></td>
								<td class="align-c"><xsl:value-of select="tuSo"/></td>
								<td class="align-c"><xsl:value-of select="denSo"/></td>								
							</tr>
						</xsl:for-each>
			      </table>	
		<div><b><br/>4. Cơ quan thuế chuyển đến (trường hợp chuyển địa điểm): </b> 
<xsl:choose>
          <xsl:when test="string(number($pluc01/cqtChuyenDen))='NaN'"><xsl:value-of select="$pluc01/cqtChuyenDen"/></xsl:when>
        <xsl:otherwise>
           <xsl:value-of select="ihtkk:getTenCT($pluc01/cqtChuyenDen)"/>
        </xsl:otherwise>
        </xsl:choose>
		</div><br/>
		
	    </div>
	    </div>
		<table style="page-break-inside: avoid;width:100%">
		<tr>
		<td>
		<xsl:call-template name="tkhaiFooter-bc26ac"/>
		<div class="ghichu">	
		<div><b><i><u>Ghi chú: </u></i></b></div><br/>
		<div>Dùng cho các trường hợp phải quyết toán hoá đơn</div>
		</div>
		<div id="sigDiv"/>
		</td>
		</tr>
		</table>
		</xsl:if>

	<!--end phu luc BK01/AC-->
	    <br/>
		<br/>
		<br/>
	</xsl:template>		
</xsl:stylesheet>