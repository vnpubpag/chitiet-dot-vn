<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_TNDN_IIR">
		<xsl:param name="mauTKhai"/>
		<div class="header_div">
			<div style="text-align:right"><b>Mẫu số: <xsl:value-of select="$mauTKhai"/></b></div><br/>
			<div style="width:100%;padding-top: 6pt;text-align:center">
			<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
			<br/>────────────<br/></div>
			<div style="width:100%;padding-top: 6pt;text-align:center">
			<b>TỜ KHAI THUẾ THU NHẬP DOANH NGHIỆP BỔ SUNG</b><br/><i>(Áp dụng đối với Quy định về tổng hợp thu nhập chịu thuế tối thiểu)</i></div>
			<div style="text-align:center">
				<b>[01]</b> Năm tài chính báo cáo: Năm <xsl:value-of select="$kyKKhai"/> 
				Từ <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/> 
				đến <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>
			</div>
			<div style="text-align:center">
				<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
					<b>[02]</b> Lần đầu: ☒           <b>[03]</b> Bổ sung lần thứ:
                </xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
					<b>[02]</b> Lần đầu: ☐           <b>[03]</b> Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                </xsl:if>
			</div>
			<div style="padding-top: 5pt">          <b>[04] Tên đơn vị hợp thành chịu trách nhiệm kê khai: </b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/></div>
			<div style="padding-top: 5pt">          <b>[05]</b> Mã số thuế theo quy định về thuế tối thiểu toàn cầu: <xsl:value-of select="$ttkthue/NNT/mst"/></div>
			<div style="padding-top: 5pt">          <b>[06] Tên đại lý thuế (nếu có): </b> <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/></div>
			<div style="padding-top: 5pt">          <b>[07]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></div>
			<div style="padding-top: 5pt">          <b>[08]</b> Hợp đồng đại lý thuế: Số <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>           ngày <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/></div>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_TKTT_QDMTT">
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<div class="footer_div">
			<table>
				<tr>
					<td style="width:30%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/>
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
					</td>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<td style="width:30%;text-align:center">
						<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> 
						tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> 
						năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i><br/>
						<b>ĐƠN VỊ CHỊU TRÁCH NHIỆM KÊ KHAI</b><br/>
						<b>hoặc ĐẠI DIỆN HỢP PHÁP CỦA</b><br/>
						<b>ĐƠN VỊ CHỊU TRÁCH NHIỆM KÊ KHAI</b><br/>
						<i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td style="width:30%;text-align:center"/>
					</xsl:if>
				</tr>
				<tr>
					<td style="width:30%"/>
					<td style="width:30%;text-align:center">
					<br/>
					<br/>					
						<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/TKhai_01_TNDN_IIR"/>	
		<xsl:variable name="pl01_tndn" select="HSoThueDTu/HSoKhaiThue/PLuc/TKhai_01_TNDN_IIR"/>
		<xsl:call-template name="tkhaiHeader_01_TNDN_IIR">
			<xsl:with-param name="mauTKhai" select="'01/TNDN-IIR'"/>
		</xsl:call-template>
	    
		<div style="padding-top: 6pt">          <b>[09] Đồng tiền khai Tờ khai thông tin: </b> <xsl:value-of select="$tkchinh/ma_DonViTien"/></div>
		
		<div style="padding-top: 6pt">          <b>[10] Lựa chọn đồng tiền kê khai Tờ khai thuế TNDN bổ sung, nộp thuế TNDN bổ sung:</b></div>
		
		<div style="padding-top: 6pt">
			<xsl:if test="$pl01_tndn/LoaiTienTNDN/tien_KhacVND='true'">
				          Đồng tiền khai Tờ khai thông tin (khác Đồng Việt Nam): ☒           Đồng Việt Nam: ☐</xsl:if>
			<xsl:if test="$pl01_tndn/LoaiTienTNDN/tien_VND='true'">
				          Đồng tiền khai Tờ khai thông tin (khác Đồng Việt Nam): ☐           Đồng Việt Nam: ☒</xsl:if>
				
			<xsl:if test="$pl01_tndn/LoaiTienTNDN/tien_KhacVND='1'">
				          Đồng tiền khai Tờ khai thông tin (khác Đồng Việt Nam): ☒           Đồng Việt Nam: ☐</xsl:if>
			<xsl:if test="$pl01_tndn/LoaiTienTNDN/tien_VND='1'">
				          Đồng tiền khai Tờ khai thông tin (khác Đồng Việt Nam): ☐           Đồng Việt Nam: ☒</xsl:if>	
		</div>
		
		<div style="padding-top: 6pt">          <b>[11] Tỷ giá quy đổi trong trường hợp khai Tờ khai thông tin bằng đồng ngoại tệ và lựa chọn khai Tờ khai thuế TNDN bổ sung, nộp thuế TNDN bổ sung bằng đồng Việt Nam: </b> <xsl:value-of select="ihtkk:formatNumber($pl01_tndn/ty_GiaQuyDoi)"/> tại Ngân hàng: <xsl:value-of select="$pl01_tndn/ten_NganHang"/></div>
		
		<div style="padding-top: 6pt;text-align:justify">
			<label class="align-l">
				<xsl:if test="$pl01_tndn/giam_TruTrachNhiem= 'true'">
				          <b>[12] Áp dụng quy định giảm trừ trách nhiệm: </b>☒</xsl:if>
				<xsl:if test="$pl01_tndn/giam_TruTrachNhiem= 'false'">
				          <b>[12] Áp dụng quy định giảm trừ trách nhiệm: </b>☐</xsl:if>
					
				<xsl:if test="$pl01_tndn/giam_TruTrachNhiem= '1'">
				          <b>[12] Áp dụng quy định giảm trừ trách nhiệm: </b>☒</xsl:if>
				<xsl:if test="$pl01_tndn/giam_TruTrachNhiem= '0'">
				          <b>[12] Áp dụng quy định giảm trừ trách nhiệm: </b>☐</xsl:if>
			</label>
		</div>
		
		<div style="padding-top: 10pt">          <b>I. TỔNG SỐ THUẾ BỔ SUNG CỦA TẬP ĐOÀN TẠI MỖI QUỐC GIA</b></div>
		<div style="padding-top: 6pt;text-align: right">Đơn vị tiền: <xsl:value-of select="$pl01_tndn/Muc_I/ma_DonViTien"/></div>
		<div style="width:100%; padding-top: 6pt">
		<table class="tkhai_table" style="width:100%">
		
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Quốc gia</b></td>
				<td class="align-c"><b>Số thuế bổ sung của Tập đoàn tại mỗi quốc gia</b></td>
			</tr>
			<tr>
				<td class="align-c">(1)</td>
				<td class="align-c">(2)</td>
				<td class="align-c">(3)</td>
			</tr>				
			<xsl:for-each select="$pl01_tndn/Muc_I/ChiTiet">
			<xsl:variable name="currentRows1" select="position()"/>																
			<tr>
				<td class="align-c"><xsl:value-of select="$currentRows1"/></td>							
				<td class="align-j"><xsl:value-of select="ten_QuocGia"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(so_ThueBoSung)"/></td>
			</tr>														 
			</xsl:for-each>
			<tr>
				<td/>
				<td class="align-l">Tổng cộng</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_tndn/Muc_I/tongCong_SoThueBoSung)"/></td>
				
			</tr>
		</table><br/>
		</div>
		
			<div style="padding-top: 6pt">          <b>II. SỐ THUẾ PHÂN BỔ CHO CÔNG TY MẸ TỪ SỐ THUẾ BỔ SUNG CỦA ĐƠN VỊ HỢP THÀNH CHỊU THUẾ SUẤT THẤP </b></div>
		
		<!-- <div style="width:90%;padding-top: 6pt;text-align: right">Đơn vị tiền: <xsl:value-of select="$pl01_tndn/Muc_II/ma_DonViTien"/></div> -->
		<div style="padding-top: 6pt;text-align: right">Đơn vị tiền: <xsl:value-of select="$pl01_tndn/Muc_II/ma_DonViTien"/></div><br/>
		
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>Mã số thuế công ty mẹ được phân bổ thuế bổ sung từ đơn vị hợp thành chịu thuế suất thấp</b></td>
				<td class="align-c"><b>Tên công ty mẹ được phân bổ thuế bổ sung từ đơn vị hợp thành chịu thuế suất thấp</b></td>
				<td class="align-c"><b>Quốc gia có đơn vị hợp thành chịu thuế suất thấp cư trú</b></td>
				
				<td class="align-c"><b>Mã số thuế/mã số doanh nghiệp đơn vị hợp thành chịu thuế suất thấp</b></td>
				<td class="align-c"><b>Tên đơn vị hợp thành chịu thuế suất thấp</b></td>
				<td class="align-c"><b>Số thuế bổ sung của đơn vị hợp thành chịu thuế suất thấp</b></td>
				
				<td class="align-c"><b>Thu nhập phân bổ theo quyền sở hữu do các chủ sở hữu khác nắm giữ</b></td>
				<td class="align-c"><b>Thu nhập theo quy định về thuế tối thiểu toàn cầu của đơn vị hợp thành chịu thuế suất thấp trong năm</b></td>
				<td class="align-c"><b>Tỷ lệ phân bổ cho công ty mẹ đối với đơn vị hợp thành chịu thuế suất thấp trong năm tài chính</b></td>
				<td class="align-c"><b>Số thuế phân bổ cho công ty mẹ từ số thuế bổ sung của đơn vị hợp thành chịu thuế suất thấp</b></td>
			</tr>
			<tr>
				<td class="align-c">(1)</td>
				<td class="align-c">(2)</td>
				<td class="align-c">(3)</td>
				<td class="align-c">(4)</td>
				<td class="align-c">(5)</td>
				<td class="align-c">(6)</td>
				<td class="align-c">(7)</td>
				<td class="align-c">(8)</td>
				<td class="align-c">(9)</td>
				<td class="align-c">(10)</td>
			</tr>				
			<xsl:for-each select="$pl01_tndn/Muc_II/so_ThueTNDN/ChiTiet">
			<xsl:variable name="currentRows1" select="position()"/>																
			<tr>
										
				<td class="align-j"><xsl:value-of select="mst_CTyMe"/></td>
				<td class="align-j"><xsl:value-of select="ten_CTyMe"/></td>
				<td class="align-j"><xsl:value-of select="ten_QuocGia"/></td>
				<td class="align-j"><xsl:value-of select="mst_MaDoanhNghiep"/></td>
				<td class="align-j"><xsl:value-of select="tenDonViHopThanh"/></td>
				
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(so_ThueBoSung)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thuNhapPhanBo)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thuNhapTheoQuyDinh)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tyLePhanBo)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soThuePhanBo)"/></td>
			</tr>														 
			</xsl:for-each>
			<tr>
				
				<td class="align-l">Tổng cộng</td>
				<td/>
				<td/>
				<td/>
				<td/>
				<td/>
				<td/>
				<td/>
				<td/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_tndn/Muc_II/so_ThueTNDN/tong_SoThuePhanBo)"/></td>
				
			</tr>
		</table><br/>
		
		
		<div style="padding-top: 6pt">          <b>III. SỐ THUẾ BỔ SUNG PHẢI NỘP</b></div><br/>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Chỉ tiêu</b></td>
				<td class="align-c"><b>Mã chỉ tiêu</b></td>
				<td class="align-c"><b>Đơn vị tiền</b></td>
				<td class="align-c"><b>Số tiền</b></td>
			</tr>
			<tr>
				<td class="align-c">(1)</td>
				<td class="align-c">(2)</td>
				<td class="align-c">(3)</td>
				<td class="align-c">(4)</td>
				<td class="align-c">(5)</td>
			</tr>																			
			<tr>
				<td class="align-c">1</td>							
				<td class="align-l">Tổng số thuế phân bổ cho công ty mẹ tại Việt Nam từ số thuế bổ sung của các đơn vị hợp thành chịu thuế suất thấp </td>
				<td class="align-c">[15]</td>
				<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonViTien"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_tndn/Muc_III/ct15)"/></td>
			</tr>
			<tr>
				<td class="align-c">2</td>							
				<td class="align-l">Tổng số thuế phân bổ cho công ty mẹ tại Việt Nam từ số thuế bổ sung của đơn vị hợp thành chịu thuế suất thấp được giảm trừ theo quy định IIR (nếu có)</td>
				<td class="align-c">[16]</td>
				<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonViTien"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_tndn/Muc_III/ct16)"/></td>
			</tr>
			<tr>
				<td class="align-c">3</td>							
				<td class="align-l">Tổng số thuế phân bổ cho công ty mẹ tại Việt Nam từ số thuế bổ sung của các đơn vị hợp thành chịu thuế suất thấp sau khi bù trừ nghĩa vụ thuế theo quy định IIR </td>
				<td class="align-c">[17]</td>
				<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonViTien"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_tndn/Muc_III/ct17)"/></td>
			</tr>
			<tr>
				<td class="align-c">4</td>							
				<td class="align-l">Tổng số thuế phân bổ cho công ty mẹ từ số thuế bổ sung của các đơn vị hợp thành chịu thuế suất thấp sau khi bù trừ nghĩa vụ thuế theo đồng Việt Nam trong trường hợp khai Tờ khai thông tin bằng đồng ngoại tệ và lựa chọn khai Tờ khai thuế TNDN bổ sung, nộp thuế TNDN bổ sung bằng đồng Việt Nam (nếu có)</td>
				<td class="align-c">[18]</td>
				<td class="align-c"><xsl:value-of select="$tkchinh/ma_DonViTien"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_tndn/Muc_III/ct18)"/></td>
			</tr>
			
		</table><br/>
		
		
		
		<div>          Tôi cam đoan số liệu, tài liệu khai trên là đúng và chịu trách nhiệm 
		trước pháp luật về những số liệu, tài liệu đã khai.</div>
		
		<xsl:call-template name="tkhaiFooter_01_TKTT_QDMTT"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
	
</xsl:stylesheet>