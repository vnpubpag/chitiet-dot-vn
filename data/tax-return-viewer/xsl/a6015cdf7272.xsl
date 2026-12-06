<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader-BC26_BLP">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				
				
				<table class="ttinnnt_table">
				<tr>
					<td class="align-c" rowSpan="2">
					<b><xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></b>
					
					<br/>-------------------
					<!--  <br/>Số: <xsl:value-of select="$tkchinh/Header/tenNNT_so"/> -->
					</td>
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
														
					</td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<!-- <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span> -->
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					<xsl:value-of select="$tkchinh/diaDanh"/>, Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'yyyy')"/>
					</td>
				</tr>
				<!-- <tr>
                    <td class="align-c" colspan="2">
                        <b data-ix-endtag="1"/> <xsl:value-of select="$tkchinh/diaDanh"/>, <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>	
                       
                    </td>
                </tr> -->
				<tr>
					<td class="align-c" colspan="2"><b>BÁO CÁO TÌNH HÌNH SỬ DỤNG BIÊN LAI THU TIỀN PHẠT</b> 
					</td>
				</tr>
				<tr>
                    <td class="align-c" colspan="2">
                        <b/> <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>	
                       
                    </td>
                </tr>
				<!-- <tr>
					<td class="align-c" colspan="2">
					
					Kính gửi: <xsl:value-of select="$tkchinh/Header/kinhGui"/>
					</td>
				</tr> -->
				<!-- <tr>
				<td colspan="2">
				&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;Căn cứ Thông tư số 10/2021/TT-BTC ngày 26/01/2021 của Bộ Tài chính hướng dẫn quản lý hành nghề dịch vụ làm thủ tục về thuế; 
				</td>
				</tr> -->
				
				<!-- <tr>
				<td colspan="2">
				&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;Căn cứ hợp đồng số  <xsl:value-of select="$tkchinh/Header/so"/> ngày  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay_thang_nam,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay_thang_nam,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay_thang_nam,'yyyy')"/> ký với <xsl:value-of select="$tkchinh/Header/ten_DaiLyThue"/>, mã số thuế <xsl:value-of select="$tkchinh/Header/mst_DaiLyThue"/>
				</td>
				</tr> -->
				<!-- <tr>
				<td colspan="2">
				&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;<xsl:value-of select="$ttkthue/NNT/tenNNT"/>, mã số thuế <xsl:value-of select="$ttkthue/NNT/mst"/>, số điện thoại:<xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/> thông báo cơ quan thuế về việc thực hiện/tạm dừng/chấm dứt hợp đồng/dịch vụ làm thủ tục về thuế như sau:
				</td>
				</tr> -->
				
				
			</table>
			</table>
			<br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>1. Tên đơn vị: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></b>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>2. Mã số thuế (nếu có): <xsl:value-of select="$ttkthue/NNT/mst"/></b>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>3. Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></b>
                                </td>
                            </tr>
                        </table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-bc26_BLP">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>	
	 <div>Đơn vị cam kết: Việc khai báo trên là đúng sự thật, nếu phát hiện khai sai đơn vị xin chịu trách nhiệm trước pháp luật./.</div>
        <table>
            <tr>
                <td class="align-c"><b>Người lập biểu</b></td>
                <td class="align-c"><i>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'yyyy')"/></i></td>						
            </tr>
			<tr>
				<td class="align-c"><i>(Ký, ghi rõ họ, tên)</i></td>
				<td class="align-c"><b>THỦ TRƯỞNG ĐƠN VỊ</b></td>
			</tr>     
			<tr>
				<td class="align-c"><xsl:value-of select="$tkchinh/nguoiLapBieu"/></td>
				<td class="align-c"><i>(Ký, ghi rõ họ, tên và đóng dấu)</i></td>
			</tr>      
			<tr>
				<td/>
				<td class="align-c">
		
				<xsl:value-of select="$tkchinh/thuTruongDonVi"/></td>
			</tr>             
	    </table>

	</xsl:template>    
  
	<xsl:template match="/">
	
        <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="''"/>
		 <xsl:call-template name="tkhaiHeader-BC26_BLP">
		<xsl:with-param name="mauTKhai" select="'BC26/BLP'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
		<div class="ndungtkhai_div">
            <div class="content">
            <div class="align-r"><i>Đơn vị tính: Số</i></div><br/>
            <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="4"><b>STT</b></td>
							<td class="align-c" rowspan="4"><b>Tên loại biên lai</b></td>
							<td class="align-c" rowspan="4"><b>Ký hiệu mẫu biên lai</b></td>
							<td class="align-c" rowspan="4"><b>Ký hiệu biên lai</b></td>
							<td class="align-c" colspan="5"><b>Số tồn đầu kỳ, nhận trong kỳ</b></td>
							<td class="align-c" colspan="8"><b>Số sử dụng, xoá bỏ, mất, cháy trong kỳ</b></td>
							<td class="align-c" rowspan="3" colspan="3"><b>Trả lại Cơ quan Thuế</b></td>
							<td class="align-c" rowspan="3" colspan="3"><b>Tồn cuối kỳ</b></td>
						</tr>
						<tr>
							<td class="align-c" rowspan="3"><b>Tổng số</b></td>
							<td class="align-c" colspan="2" rowspan="2"><b>Số tồn đầu kỳ</b></td>
							<td class="align-c" colspan="2" rowspan="2"><b>Số nhận trong kỳ</b></td>
							<td class="align-c" colspan="3" rowspan="2"><b>Tổng số sử dụng, xoá bỏ, mất, cháy</b></td>
							<td class="align-c" colspan="5"><b>Trong đó</b></td>
						</tr>
						<tr>
							<td class="align-c" rowspan="2"><b>Đã sử dụng</b></td>
							<td class="align-c" colspan="2"><b>Xoá bỏ</b></td>
							<td class="align-c" colspan="2"><b>Mất, cháy</b></td>
							
						</tr>
						<tr>
                            <td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến Số</b></td>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến Số</b></td>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến Số</b></td>
							<td class="align-c"><b>Cộng</b></td>							
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến Số</b></td>
							<td class="align-c"><b>Cộng</b></td>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến Số</b></td>
							<td class="align-c"><b>Số lượng</b></td>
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
							<td class="align-c"><b>(14)</b></td>
							<td class="align-c"><b>(15)</b></td>
							<td class="align-c"><b>(16)</b></td>
							<td class="align-c"><b>(17)</b></td>
							<td class="align-c"><b>(18)</b></td>
							<td class="align-c"><b>(19)</b></td>
							<td class="align-c"><b>(20)</b></td>
							<td class="align-c"><b>(21)</b></td>
							<td class="align-c"><b>(22)</b></td>
							<td class="align-c"><b>(23)</b></td>
						</tr>
                        <xsl:for-each select="$tkchinh/BKeBienLai/CTietBKeBienLai">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td><xsl:value-of select="tenBienLai"/></td>
								<td class="align-c"><xsl:value-of select="kyHieuMauBienLai"/></td>
								<td class="align-c"><xsl:value-of select="kyHieuBienLai"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTon_tongSo)"/></td>
								<td class="align-c"><xsl:value-of select="soTonDauKy_tuSo"/></td>
								<td class="align-c"><xsl:value-of select="soTonDauKy_denSo"/></td>
								<td class="align-c"><xsl:value-of select="nhanTrongKy_tuSo"/></td>
								<td class="align-c"><xsl:value-of select="nhanTrongKy_denSo"/></td>
								<td class="align-c"><xsl:value-of select="tongSoSuDung_tuSo"/></td>
								<td class="align-c"><xsl:value-of select="tongSoSuDung_denSo"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongSoSuDung_cong)"/></td>
								<td class="align-r"><xsl:value-of select="soDaSDung"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(xoaBo_soLuong)"/></td>
								<td class="align-c"><xsl:value-of select="xoaBo_so"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(matChay_soLuong)"/></td>
								<td class="align-c"><xsl:value-of select="matChay_so"/></td>
								<td class="align-c"><xsl:value-of select="traLai_tuSo"/></td>
								<td class="align-c"><xsl:value-of select="traLai_denso"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(traLai_cong)"/></td>
								<td class="align-c"><xsl:value-of select="tonCuoiKy_tuSo"/></td>
								<td class="align-c"><xsl:value-of select="tonCuoiKy_denSo"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tonCuoiKy_soLuong)"/></td>
							</tr>
						</xsl:for-each>
						<tr>
							<td class="align-c" colspan="4"><b>Tổng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCongSoTonDKy)"/></b></td>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCongSDung)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCongDaSDung)"/></b></td>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCongTraLai)"/></b></td>
							<td/>
							<td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCongSoTonCKy)"/></b></td>
						</tr>
			      </table>
	        <br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  
	        <xsl:call-template name="tkhaiFooter-bc26_BLP"/>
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