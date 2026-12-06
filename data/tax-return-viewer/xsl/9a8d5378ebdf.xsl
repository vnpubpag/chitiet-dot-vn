<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        <xsl:param name="mauTBao"/>
        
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
            <table class="tb_header">						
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
		 <xsl:call-template name="tkhaiHeader-BC26">
		<xsl:with-param name="mauTKhai" select="'BC26/AC'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
		<div class="ndungtkhai_div">
            <div class="content">
	        <table>
				<tr>
					<td>Kỳ báo cáo cuối cùng 
							<xsl:if test="$tkchinh/kyBCaoCuoi = 'true'"> [x]</xsl:if>
							 <xsl:if test="$tkchinh/kyBCaoCuoi = 'false'">[]</xsl:if>			
							 <xsl:if test="$tkchinh/kyBCaoCuoi = '1'"> [x]</xsl:if>
							 <xsl:if test="$tkchinh/kyBCaoCuoi = '0'">[]</xsl:if>	
			</td>
					<td>Chuyển địa điểm 
							<xsl:if test="$tkchinh/chuyenDiaDiem = 'true'"> [x]</xsl:if>
							 <xsl:if test="$tkchinh/chuyenDiaDiem = 'false'">[]</xsl:if>			
							 <xsl:if test="$tkchinh/chuyenDiaDiem = '1'"> [x]</xsl:if>
							 <xsl:if test="$tkchinh/chuyenDiaDiem = '0'">[]</xsl:if>	
						</td>
				</tr>
				<tr>
					<td>Ngày đầu kỳ báo cáo: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayDauKyBC,'dd/mm/yyyy')"/></td>
					<td>Ngày cuối kỳ báo cáo: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayCuoiKyBC,'dd/mm/yyyy')"/></td>
				</tr>							
			</table>
             <div class="align-r"><i>Đơn vị tính: Số</i></div><br/>
            <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Tên loại hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Ký hiệu mẫu hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Hình thức hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Số lượng tồn đầu kỳ</b></td>
							<td class="align-c" rowspan="2"><b>Số lượng mua, phát hành trong kỳ</b></td>
							<td class="align-c" colspan="5"><b>Sử dụng trong kỳ</b></td>
							<td class="align-c" rowspan="2"><b>Tồn cuối kỳ</b></td>
							<td class="align-c" rowspan="2"><b>Ghi chú</b></td>
						</tr>
						<tr>
 						     <td class="align-c"><b>Sử dụng</b></td>
							<td class="align-c"><b>Xóa bỏ</b></td>
							<td class="align-c"><b>Mất</b></td>
							<td class="align-c"><b>Hủy</b></td>
							<td class="align-c"><b>Cộng</b></td>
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
							<td class="align-c"><b>(12)</b></td>
							<td class="align-c"><b>(13)</b></td>
						</tr>
                        <xsl:for-each select="$tkchinh/HoaDon/ChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="tenHDon"/></td>
								<td class="align-c"><xsl:value-of select="kHieuMauHDon"/></td>
								<td class="align-c"><xsl:value-of select="hinhThucHDon"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuongTonDauKy)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuongMuaPHanhTKy)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuongSuDung)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuongXoaBo)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuongMat)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuongHuy)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(cong_SuDungTKy)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tonCuoiKy)"/></td>
								<td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
						</xsl:for-each>
			      </table>
	        <br/>
			<table style="page-break-inside: avoid;width:100%">
			<tr>
			<td>	  
	        <xsl:call-template name="tkhaiFooter-bc26ac"/>
			<div id="sigDiv"/>
			</td>
			</tr>
			</table>
		</div>	
		</div>
		<br/>
		<br/>
		<br/>
		
	</xsl:template>		
</xsl:stylesheet>