<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        
        <tr>
            <td style="width:80%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai_"/>
                        </b>
                        <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
                    </div>
                </div>	
            </td>
			 
        </tr> 
        <tr>
            <td class="tentkhai">
                <xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
            </td>
        </tr>
        <tr>
            <td class="mtatentkhai">
                <div style="width:80% ">
                    <xsl:value-of select="$ghuchuTK_"/>
                </div>
            </td><td/>					
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader-BC26">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
       
        <div class="header_div">			
            <table>						
                 <xsl:call-template name="BieuNguDatNuoc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="ttkthue_" select="$ttkthue"/>
                    <xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
                </xsl:call-template>
                <tr>
                    <td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>	
                       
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
                                    <b>3. Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></b>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter-bc01ac">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div>Đơn vị cam kết: Việc khai báo trên là đúng sự thật, nếu phát hiện khai sai đơn vị xin chịu trách nhiệm trước pháp luật./.</div><br/>
        <table>
	        <colgroup>
				<col width="200px"/>
				<col width="200px"/>
				<col width="200px"/>
			</colgroup>
	            <tr>
	                <td/>
	                <td/>
					<td class="align-c"><i>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLapBCao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLapBCao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLapBCao,'yyyy')"/></i></td>
				</tr>
				<tr>
                    <td/>
	                <td/>					
					<td class="align-c"><b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b></td>
				</tr>
				<tr>
                    <td/>
	                <td/>						
					<td class="align-c"><i>(Ký, đóng dấu và ghi rõ họ tên)</i></td>
				</tr>
				<tr>
                    <td/>
	                <td/>						
					<td class="align-c"><xsl:value-of select="$tkchinh/nguoiDaiDien"/></td>
				</tr>
		</table>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 26/2015/TT-BTC ngày 27/2/2015 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader-BC26">
		<xsl:with-param name="mauTKhai" select="'BC01/AC'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
	<div class="ndungtkhai_div">
    <div class="content">
	        <div>Kỳ báo cáo cuối cùng 
		                    <xsl:if test="$tkchinh/kyBaoCaoCuoiCung = 'true'"> [x]</xsl:if>
							 <xsl:if test="$tkchinh/kyBaoCaoCuoiCung = 'false'">[]</xsl:if>			
							 <xsl:if test="$tkchinh/kyBaoCaoCuoiCung = '1'"> [x]</xsl:if>
							 <xsl:if test="$tkchinh/kyBaoCaoCuoiCung = '0'">[]</xsl:if>		        
	        </div>
	        <table>
				<tr>
					<td>Ngày đầu kỳ báo cáo: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayDauKyBaoCao,'dd/mm/yyyy')"/></td>
					<td>Ngày cuối kỳ báo cáo: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayCuoiKyBaoCao,'dd/mm/yyyy')"/></td>
				</tr>
			</table>
            <div class="align-r"><i>Đơn vị tính: Số</i></div><br/>
            <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" colspan="2"><b>Tổ chức, cá nhân đặt in/sử dụng phần mềm tự in hoá đơn</b></td>
							<td class="align-c" colspan="2"><b>Hợp đồng</b></td>
							<td class="align-c" rowspan="2"><b>Tên hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Ký hiệu mẫu hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Ký hiệu hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Từ số</b></td>
							<td class="align-c" rowspan="2"><b>Đến số</b></td>
							<td class="align-c" rowspan="2"><b>Số lượng</b></td>
						</tr>
						<tr>
                            <td class="align-c"><b>Mã số thuế </b></td>
							<td class="align-c"><b>Tên</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Ngày</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
							<td class="align-c"><b>(9)</b></td>
							<td class="align-c"><b>(10)</b></td>
							<td class="align-c"><b>(11)</b></td>
						</tr>
                        <xsl:for-each select="$tkchinh/HoaDon/ChiTietHoaDon">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-c"><xsl:value-of select="mst"/></td>
								<td class="align-l"><xsl:value-of select="ten"/></td>
								<td class="align-l"><xsl:value-of select="so"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngay,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="tenHDon"/></td>
								<td class="align-c"><xsl:value-of select="mauHDon"/></td>
								<td class="align-c"><xsl:value-of select="kyHieu"/></td>
								<td class="align-c"><xsl:value-of select="tuSo"/></td>
								<td class="align-c"><xsl:value-of select="denSo"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuong)"/></td>
							</tr>
						</xsl:for-each>
	    </table>
		<table style="page-break-inside: avoid;width:100%">
		<tr>
		<td>	  
        <xsl:call-template name="tkhaiFooter-bc01ac"/>
		<div id="sigDiv"/>
		</td>
		</tr>
		</table>
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>